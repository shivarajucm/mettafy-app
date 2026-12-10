# Guided multimodal assessments (assessment engine)

This engine runs a **guided assessment**, called a pathway. A pathway is several short steps in one sitting. The steps can be:

- validated questionnaires
- a "right now" self-report
- simple thinking games
- a listening task
- speaking tasks and a video conversation, only when the person chooses them

The result is one report. Its layers are kept separate and are never added into a combined score.

It extends the existing assessment module. It is not a parallel system. Questionnaire steps reuse the existing questionnaire sessions, scoring, release gate and history.

| Where | What |
|---|---|
| `backend/app/modules/assessment/` | `pathways.py` (blueprints), `rules.py` (rule DSL), `orchestrator.py` (state machine), `stimuli.py`, `task_scoring.py`, `speech.py`, `video.py`, `media.py`, `processing.py` (job queue), `report.py`, `engine_router.py`, `admin_engine_router.py`, `engine_models.py` |
| `backend/app/core/storage.py` | Private file storage: Cloudinary, or a local folder in development |
| `lib/features/assessment/data/engine_api.dart` | Member API and models |
| `lib/features/assessment/presentation/` | `pathway_screen.dart`, `run_screen.dart`, `run_report_screen.dart` (plus `mobile/` and `web/` layouts), and `shared/engine/` (task widgets, recorders, shapes, report parts) |
| `lib/features/admin/` | The "Assessments" admin workspace: pathways, media library, collections, reviewers, licensing register, analytics |
| Migration | `0010_assessment_engine` |

## 1. Pathways (blueprints)

A blueprint is versioned JSON, validated with pydantic. Each one has:

- an objective, intended use, population, referral wording, limitations and preparation
- modes (`quick` / `standard` / `comprehensive`), each with its own steps
- stages (chapters) and tasks
- rules
- access (`free` / `pro`), and `clinician_assisted`

There are seven built-in pathways, each version "1":

| Pathway | Access | Notes |
|---|---|---|
| `general_wellbeing` | free | |
| `mood_wellbeing` | free | |
| `worry_stress` | free | |
| `emotions_social` | free | Needs an approved face set |
| `focus_memory` | Pro | |
| `full_picture` | Pro | |
| `with_professional` | — | Assigned by a professional only |

**Lifecycle:** `draft` → `approved` → `published` → `retired`.

- **Approve:** needs an active clinical reviewer. Approval records their name and qualification against the blueprint checksum.
- **Publish:** needs approval and an unchanged checksum. Publishing retires the previous version.
- **Built-in drafts:** they are re-synced on start-up. If a built-in draft changed, its approval is cleared.

**Release gate:** when the gate is on (production), members see only published pathways, and questionnaire steps are offered only for instruments whose release gate is cleared. When the gate is off (development), the newest draft is offered as well, marked "Preview: not yet reviewed".

## 2. Run state machine

```
created → eligibility_check → consent_pending → ready → in_progress ⇄ paused
        → processing → quality_review → completed | requires_clinical_review
(any open state) → cancelled ; failed
```

- **One open run per pathway.** Starting the pathway again resumes the open run.
- **Consent.** The run's own consent covers the screening acknowledgement and processing. Recording a voice or video also needs the account-level `audio` / `video` consent. The app asks for it on the run's consent screen, and it can be withdrawn later in Privacy.
- **Readiness.** The app sends the state of the microphone, camera and speaker (`available`, `denied`, `unsupported`, `declined` or `unknown`) and the device details. Reaction times are only ever compared within the same device class.
- **Logging.** Every decision is logged in `assessment_decisions`. Core decisions are logged as `core.*` and tagged `core-1`. Blueprint rules carry their `rules_version`.

## 3. Rules DSL

The rules are a closed, data-only language, and nothing is ever evaluated as code.

**Conditions** (they can be combined with `all`, `any` and `not`):

- `safety`
- `mode_in`
- `modality` + `in`
- `consent` + `is`
- `task` + `status_in`, or `task` + `quality`
- `result` + `band_in` (optionally with `domain`)

**Actions:**

- `include`: turns on a conditional task
- `skip`
- `offer_retry`
- `require_review`

The server also marks a task unavailable on its own, and records why. The reasons are:

- `instrument_not_released`
- `{microphone|camera|speaker}_{denied|unsupported|declined}`
- `declined_audio` / `declined_video`
- `no_approved_media`

## 4. Tasks

The server sets every stimulus. It is generated from a seed (the run, task and attempt), with a generator version. The app receives it with the answers stripped out, shows exactly that, and sends back raw events: what was shown, the response and the time it took. It also sends `interrupted` when the app went to the background during the task. **The server does all the scoring** (`task_scoring.py`, version `t1.0`).

| Kind | Widget | Measures |
|---|---|---|
| `visual_attention` / `auditory_attention` | `GoNoGoTask` | Accuracy, hits and false alarms, d′ (log-linear), median RT |
| `visual_memory` | `MemoryTask` | Immediate and delayed recognition |
| `pattern_recognition` | `PatternTask` | Items correct, time per item |
| `task_switching` | `SwitchingTask` | Accuracy, switch cost, perseveration |
| `emotion_recognition` | `EmotionTask` | Matches (needs a licensed, approved face set) |
| `self_report` | `SelfReportTask` | Our own 0–10 sliders, each one skippable |
| `speech_fluency` / `speech_semantic` | `SpeechTask` | Speaking time, pauses, pitch variation, signal quality. The story-recall and word measures need a transcript. |
| `video_interview` | `VideoInterviewTask` | Face visible, position change, brightness, sharpness, plus the voice measures. **No emotion inference.** |

- **Retries.** When a step's quality is poor, the person is offered one retry (`MAX_ATTEMPTS = 2`).
- **Questionnaire steps.** These open `/assess/:id/run?run=&task=`. The check starts straight away (the consent screen was already done), and the saved result is posted back to the run.
- **Input.** Every task works with touch, mouse and keyboard: space or enter for go/no-go, and F/J or ←/→ for switching.

## 5. Recordings

1. The app records WAV (16 kHz mono PCM) on every platform, and MP4 or WebM video from the camera.
2. The upload is multipart. The server identifies the file type from its bytes and rejects files over 8 MB (audio) or 60 MB (video).
3. The file is stored privately at `recordings/<user>/<recording id>`.
4. A job in the Postgres queue (`assessment_jobs`, `FOR UPDATE SKIP LOCKED`, with back-off and dead jobs) measures the recording. Video is analysed with OpenCV, and ffmpeg extracts its audio track for the voice measures.
5. The raw file is **deleted straight after measuring**, unless the person chose "keep for 7 days" (`RECORDING_KEEP_DAYS`). An hourly sweep deletes expired files.
6. People can delete recordings from the report at any time. Account erasure deletes them too.

**Transcription** is off by default (`TRANSCRIBE_BACKEND=none`). To turn it on, install `requirements-speech.txt` (faster-whisper) and set `TRANSCRIBE_BACKEND=faster_whisper`. Transcripts go through the safety screen.

## 6. Media library and licensing

- **Assets.** Every asset carries its full licence details:
  - source and owner
  - licence type and URL
  - whether commercial use and modification are allowed
  - the required attribution
  - a consent reference, for images of people
  - territory and expiry
- **Approval** is blocked until:
  - the licence is confirmed by a named person
  - commercial use is allowed
  - images of people have a consent reference
  - facial-expression assets have a clinical reviewer
- **Versions** are stored at `stimuli/<key>/v<n>`. The file type is checked from its bytes.
- **Collections** are published and versioned. A run pins the collection version it started with, and every use is recorded in `assessment_media_usage`.
- **Delivery.** Stimuli reach the app through signed, expiring links (`/api/assessment/media/{version}?exp&sig`). These links need no login, so audio players and image widgets can open them.
- **Built-in sounds.** The two listening-task tones are generated in code and ship approved as the "auditory-tones" collection.
- **Face set.** None ships. `emotions_social` stays unavailable until a licensed, consented and reviewed face set is published as "faces-core".

The admin **Licensing register** lists the questionnaires, media, software and AI models in use. It is the starting point for a legal review.

## 7. Report (`r1.0`)

The report has these sections, in order:

- **Questionnaires.** Each shows its band, with "not a diagnosis".
- **Thinking tasks.** One plain number each. Each is compared with the person's last comparable result, meaning the same task, scoring version and device class.
- **Speaking, and Video.** Both are marked *exploratory*.
- **What this is based on.** The steps that were missed, and why.
- **Data quality.**
- **Limitations.**
- **Suggestions.** Each comes with its reason, and each links to an existing area of the app (Help now, Care, sleep, breathing, the meditation or yoga library, or Assessments).

`combined_score` is deliberately `null`.

When a safety flag is raised:

- the crisis card comes first
- the run ends as `requires_clinical_review`

**Optional AI summary.** It is written by Ollama, and only when the person has given `ai_processing` consent. It is labelled "Written by AI… Not a clinician", and it is rejected if it contains numbers or diagnostic words.

## 8. Professionals

These endpoints need care access that includes `screening_results`:

- `POST /pro/runs` assigns a `clinician_assisted` pathway, optionally limited to some of its tasks
- `GET /pro/runs` lists them
- `GET /pro/runs/{id}/report` opens the report
- `POST /pro/runs/{id}/review` records the review

## 9. Configuration and deployment

| Setting | Default | Notes |
|---|---|---|
| `CLOUDINARY_URL` | — | **Required in production.** `cloudinary://<key>:<secret>@<cloud>`. Goes in `backend/.env`, never in chat or git. Files are uploaded as `type=authenticated` and served via short-lived signed URLs. |
| `CLOUDINARY_FOLDER` | `mettafy` | Root folder |
| `STORAGE_DIR` | `/srv/storage` | Local store when no Cloudinary URL is set (development). Mounted at `backend/storage/` and git-ignored. |
| `RECORDING_KEEP_DAYS` | 7 | How long raw recordings are kept, when the person opted in |
| `ASSESSMENT_WORKER_SECONDS` | 5 | Worker poll interval |
| `TRANSCRIBE_BACKEND` / `WHISPER_MODEL` | `none` / `small` | Optional transcription |

- The API image includes ffmpeg, numpy and opencv-python-headless.
- The worker runs inside the API process, started and stopped in the app's lifespan. The daily jobs (`jobs.py`) also run the recording sweep.
- Flutter needs `record` (BSD-3), `camera` (BSD-3) and `audioplayers` (MIT). The iOS and Android microphone and camera permission strings are already in place.

## 10. Open items before release

- **Clinical.** A reviewer must approve each pathway: the steps, wording, rules, suggestions and limitations. The thinking games have no norms, which is why the report never labels those results as good or bad. Bands and cut-offs for any new instrument (DASS-21, K10) need the same sign-off as in `ASSESSMENT_RELEASE.md`.
- **AI summary.** The optional summary comes from the local model and is checked before it is shown. The check rejects diagnosis words and numbers. It also rejects any mention of games, speaking or answers when that kind of step was not completed, because a small model will otherwise describe skipped steps as done. It can still add harmless filler, so the summary should be reviewed with the rest of the wording, or switched off for launch.
- **Legal.** The DASS-21 and K10 licences need confirming. Any face set needs a commercial licence and consent from the people photographed. Recording privacy text needs adding to the privacy policy: what is measured, how long it is kept, and that Cloudinary is a processor.
- **Validation.** The speech, video and game measures are exploratory. They must stay labelled that way, with no diagnostic language, until they have been studied.
- **Translations.** About 190 new `eng*` strings are English only, in `lib/l10n/src/assess_engine/`. The speech prompts and story are English only, and so is story recall.
- **Devices.** Recording and the camera are built on the plugins but have not been tested on real iOS or Android devices or browsers. Web video comes as WebM. The server handles it through ffmpeg, but it needs testing on Safari.
