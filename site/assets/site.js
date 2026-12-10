/* Mettafy public site. No dependencies, no trackers, no cookies.
   Every effect respects prefers-reduced-motion; content works without JS. */
(() => {
  "use strict";

  const $ = (s, r = document) => r.querySelector(s);
  const $$ = (s, r = document) => Array.from(r.querySelectorAll(s));
  const reduced = matchMedia("(prefers-reduced-motion: reduce)").matches;
  const finePointer = matchMedia("(hover: hover) and (pointer: fine)").matches;
  const config = JSON.parse($("#site-config")?.textContent || "{}");
  const kb = JSON.parse($("#kb")?.textContent || '{"entries":[]}').entries;

  document.documentElement.classList.add("js");

  /** Analytics hook: listen for "mf:track" if you add a privacy-friendly tool. */
  const track = (name, data = {}) => window.dispatchEvent(new CustomEvent("mf:track", { detail: { name, ...data } }));
  document.addEventListener("click", (e) => {
    const t = e.target.closest("[data-track]");
    if (t) track(t.dataset.track, { href: t.getAttribute("href") });
  });

  // ── Header, progress, active section ───────────────────────────────
  const nav = $("[data-nav]");
  const bar = $(".progress span");
  let ticking = false;
  const onScroll = () => {
    if (ticking) return;
    ticking = true;
    requestAnimationFrame(() => {
      const y = scrollY;
      nav.classList.toggle("is-solid", y > 40);
      const max = document.documentElement.scrollHeight - innerHeight;
      bar.style.setProperty("--p", max > 0 ? (y / max).toFixed(4) : 0);
      ticking = false;
    });
  };
  addEventListener("scroll", onScroll, { passive: true });
  onScroll();

  const links = new Map($$(".nav__links a").map((a) => [a.getAttribute("href").slice(1), a]));
  const sectionSpy = new IntersectionObserver((entries) => {
    entries.forEach((en) => {
      if (!en.isIntersecting) return;
      links.forEach((a) => a.classList.remove("is-active"));
      links.get(en.target.id)?.classList.add("is-active");
    });
  }, { rootMargin: "-45% 0px -50% 0px" });
  links.forEach((_, id) => { const s = document.getElementById(id); if (s) sectionSpy.observe(s); });

  // ── Mobile menu ────────────────────────────────────────────────────
  const toggle = $("[data-menu-toggle]");
  const menu = $("#menu");
  const setMenu = (open) => {
    toggle.setAttribute("aria-expanded", String(open));
    toggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
    menu.hidden = !open;
    document.body.classList.toggle("menu-open", open);
  };
  toggle.addEventListener("click", () => setMenu(menu.hidden));
  menu.addEventListener("click", (e) => { if (e.target.closest("a")) setMenu(false); });
  addEventListener("keydown", (e) => { if (e.key === "Escape" && !menu.hidden) { setMenu(false); toggle.focus(); } });
  matchMedia("(min-width: 1081px)").addEventListener("change", (m) => { if (m.matches) setMenu(false); });

  // ── Reveal on scroll (staggered within a group) ────────────────────
  const reveals = $$(".reveal");
  reveals.forEach((el) => {
    const sibs = Array.from(el.parentElement.children).filter((c) => c.classList.contains("reveal"));
    el.style.setProperty("--d", `${Math.min(sibs.indexOf(el), 6) * 0.08}s`);
  });
  if (reduced || !("IntersectionObserver" in window)) {
    reveals.forEach((el) => el.classList.add("is-visible"));
  } else {
    const io = new IntersectionObserver((entries) => {
      entries.forEach((en) => {
        if (en.isIntersecting) { en.target.classList.add("is-visible"); io.unobserve(en.target); }
      });
    }, { rootMargin: "0px 0px -8% 0px", threshold: 0.08 });
    reveals.forEach((el) => io.observe(el));
  }

  // ── Spotlight cards and magnetic buttons ───────────────────────────
  if (finePointer && !reduced) {
    $$("[data-spot]").forEach((card) => {
      card.addEventListener("pointermove", (e) => {
        const r = card.getBoundingClientRect();
        card.style.setProperty("--mx", `${e.clientX - r.left}px`);
        card.style.setProperty("--my", `${e.clientY - r.top}px`);
      });
    });
    $$(".magnetic").forEach((b) => {
      b.addEventListener("pointermove", (e) => {
        const r = b.getBoundingClientRect();
        const x = (e.clientX - r.left - r.width / 2) * 0.18;
        const y = (e.clientY - r.top - r.height / 2) * 0.28;
        b.style.transform = `translate(${x}px, ${y}px)`;
      });
      b.addEventListener("pointerleave", () => { b.style.transform = ""; });
    });

    // Hero: phone tilts and cards drift with the pointer.
    const hero = $(".hero");
    const phone = $(".phone");
    const floats = $$(".float");
    hero?.addEventListener("pointermove", (e) => {
      const nx = e.clientX / innerWidth - 0.5;
      const ny = e.clientY / innerHeight - 0.5;
      phone.style.setProperty("--ry", `${-10 + nx * 14}deg`);
      phone.style.setProperty("--rx", `${6 - ny * 10}deg`);
      floats.forEach((f) => {
        const d = parseFloat(f.dataset.depth || 1);
        f.style.setProperty("--fx", `${nx * 18 * d}px`);
        f.style.setProperty("--fy", `${ny * 14 * d}px`);
      });
    });
    hero?.addEventListener("pointerleave", () => {
      phone.style.removeProperty("--ry");
      phone.style.removeProperty("--rx");
      floats.forEach((f) => { f.style.removeProperty("--fx"); f.style.removeProperty("--fy"); });
    });
  }

  // ── Try a check-in ─────────────────────────────────────────────────
  const plans = {
    low: { img: "loving-kindness", title: "Loving-kindness for hard days", meta: "8 min · Meditate", note: "On low days Mettafy keeps the plan small and kind, and makes it easy to talk to the companion or a professional." },
    tense: { img: "breathing-reset", title: "Breathing reset", meta: "2 min · Breathe", note: "A longer out-breath helps the body settle. Mettafy suggests a short one first, then something to unwind." },
    okay: { img: "mindful-walking", title: "Mindful walking", meta: "10 min · Move", note: "Steady days are a good time to build a habit you can lean on later." },
    tired: { img: "sleep-story", title: "Sleep story", meta: "18 min · Sleep", note: "Tired evenings get a wind-down plan, and your check-ins show how sleep and mood move together." },
    good: { img: "morning-stretch", title: "Morning stretch", meta: "6 min · Move", note: "Good days count too. Noticing what helped makes it easier to find again." },
  };
  const tryBox = $("[data-try]");
  if (tryBox) {
    const out = $("[data-try-out]", tryBox);
    const btns = $$("[data-mood]", tryBox);
    const pick = (btn) => {
      btns.forEach((b) => { b.setAttribute("aria-checked", String(b === btn)); b.tabIndex = b === btn ? 0 : -1; });
      const p = plans[btn.dataset.mood];
      out.replaceChildren();
      const card = el("div", "suggest");
      const img = el("img");
      Object.assign(img, { src: `/assets/img/${p.img}.webp`, alt: "", width: 64, height: 64 });
      const txt = el("div");
      txt.append(el("small", null, "Suggested for you"), el("b", null, p.title), el("small", null, p.meta));
      card.append(img, txt);
      const note = el("p", "suggest__note", `${p.note} `);
      const a = el("a", null, "Start your plan");
      a.href = `${config.appUrl}#/onboarding`;
      note.append(a);
      out.append(card, note);
      track("try_checkin", { mood: btn.dataset.mood });
    };
    btns.forEach((b, i) => {
      b.tabIndex = i === 0 ? 0 : -1;
      b.addEventListener("click", () => pick(b));
      b.addEventListener("keydown", (e) => {
        const d = { ArrowRight: 1, ArrowDown: 1, ArrowLeft: -1, ArrowUp: -1 }[e.key];
        if (!d) return;
        e.preventDefault();
        const n = btns[(i + d + btns.length) % btns.length];
        n.focus();
        pick(n);
      });
    });
  }

  // ── Breathe for a minute (4 s in, 6 s out, 6 rounds) ───────────────
  const breathBtn = $("[data-breathe-toggle]");
  if (breathBtn) {
    const box = $("[data-breath]");
    const txt = $("[data-breath-txt]");
    const sr = $("[data-breath-sr]");
    const label = $("span", breathBtn);
    let timer = null;
    let round = 0;
    const stop = (done) => {
      clearTimeout(timer);
      timer = null;
      box.style.setProperty("--b", 1);
      box.classList.remove("is-out");
      txt.textContent = done ? "Well done" : "Ready";
      sr.textContent = done ? "Finished. Well done." : "";
      label.textContent = done ? "Breathe again" : "Breathe for a minute";
      breathBtn.setAttribute("aria-pressed", "false");
    };
    const phase = (inhale) => {
      if (round >= 6) return stop(true);
      box.classList.toggle("is-out", !inhale);
      box.style.setProperty("--b", inhale ? 1.75 : 1);
      txt.textContent = inhale ? "Breathe in" : "Breathe out";
      sr.textContent = txt.textContent;
      if (!inhale) round++;
      timer = setTimeout(() => phase(!inhale), inhale ? 4000 : 6000);
    };
    breathBtn.addEventListener("click", () => {
      if (timer) return stop(false);
      round = 0;
      breathBtn.setAttribute("aria-pressed", "true");
      label.textContent = "Stop";
      phase(true);
      track("breathe_demo");
    });
  }

  // ── Companion conversation plays once when seen ────────────────────
  const chat = $("[data-chat]");
  if (chat) {
    const steps = $$("[data-step]", chat);
    const typing = $("[data-typing]", chat);
    const play = async () => {
      for (const s of steps) {
        const ai = !s.classList.contains("msg--me");
        if (ai && !reduced) { typing.classList.add("is-on"); await wait(900 + Math.min(s.textContent.length * 12, 1400)); typing.classList.remove("is-on"); }
        s.classList.add("is-in");
        await wait(reduced ? 0 : 500);
      }
    };
    if (reduced) steps.forEach((s) => s.classList.add("is-in"));
    else {
      const io = new IntersectionObserver((en) => { if (en[0].isIntersecting) { io.disconnect(); play(); } }, { threshold: 0.35 });
      io.observe(chat);
    }
  }

  // ── How it works: highlight the step in the middle of the screen ───
  const stepEls = $$(".step");
  if (stepEls.length && "IntersectionObserver" in window) {
    const io = new IntersectionObserver((entries) => {
      entries.forEach((en) => { if (en.isIntersecting) { stepEls.forEach((s) => s.classList.toggle("is-current", s === en.target)); } });
    }, { rootMargin: "-45% 0px -45% 0px" });
    stepEls.forEach((s) => io.observe(s));
  }

  // ── Pricing toggle ─────────────────────────────────────────────────
  const billing = $("[data-billing]");
  if (billing) {
    const btns = $$("[data-period]", billing);
    const thumb = $(".toggle__thumb", billing);
    const set = (period) => {
      btns.forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.period === period)));
      thumb.style.setProperty("--t", period === "yearly" ? "100%" : "0%");
      $$("[data-price],[data-per],[data-note]").forEach((n) => { n.textContent = n.dataset[period]; });
      const price = $("[data-price]");
      price.classList.remove("is-swap"); void price.offsetWidth; price.classList.add("is-swap");
    };
    btns.forEach((b) => b.addEventListener("click", () => set(b.dataset.period)));
  }

  // ── FAQ: open the question named in the URL hash ───────────────────
  const openFaq = (id) => {
    const d = document.getElementById(id);
    if (d && d.tagName === "DETAILS") { d.open = true; d.scrollIntoView({ behavior: reduced ? "auto" : "smooth", block: "center" }); }
  };
  if (location.hash.startsWith("#faq-")) openFaq(location.hash.slice(1));
  $$(".qa").forEach((d) => d.addEventListener("toggle", () => { if (d.open) track("faq_open", { id: d.id }); }));

  // ── Ask Mettafy ────────────────────────────────────────────────────
  const fab = $("[data-ask-open]");
  const panel = $("#ask");
  const log = $("[data-ask-log]");
  const form = $("[data-ask-form]");
  const input = $("#ask-q");
  const chips = $("[data-ask-chips]");
  const sendBtn = $("button[type=submit]", form);
  let busy = false;

  const openAsk = () => {
    panel.hidden = false;
    fab.setAttribute("aria-expanded", "true");
    setTimeout(() => input.focus(), 50);
    track("ask_open");
  };
  const closeAsk = () => {
    panel.hidden = true;
    fab.setAttribute("aria-expanded", "false");
    fab.focus();
  };
  fab.addEventListener("click", openAsk);
  $("[data-ask-close]").addEventListener("click", closeAsk);
  panel.addEventListener("keydown", (e) => { if (e.key === "Escape") closeAsk(); });

  const setChips = (qs) => {
    chips.replaceChildren(...qs.map((q) => {
      const b = el("button", null, q);
      b.type = "button";
      b.addEventListener("click", () => ask(q));
      return b;
    }));
  };
  setChips(kb.filter((e) => e.faq).slice(0, 4).map((e) => e.q));

  const scrollLog = () => { log.scrollTop = log.scrollHeight; };

  const renderAnswer = (r, offline) => {
    if (r.kind === "crisis") {
      const b = el("div", "bubble bubble--crisis", r.answer);
      const calls = el("div", "bubble__calls");
      (r.support || [{ name: "Emergency", number: "112" }, { name: "Tele-MANAS", number: "14416" }]).forEach((c) => {
        const a = el("a", null, `${c.name} · ${c.number}`);
        a.href = `tel:${c.number}`;
        calls.append(a);
      });
      b.append(calls);
      return b;
    }
    const b = el("div", "bubble bubble--ai", r.answer);
    if (r.sources?.length) {
      const src = el("div", "bubble__src");
      r.sources.forEach((s) => {
        if (!document.getElementById(`faq-${s.id}`)) return;
        const a = el("a", null, s.q);
        a.href = `#faq-${s.id}`;
        a.addEventListener("click", (e) => { e.preventDefault(); openFaq(`faq-${s.id}`); history.replaceState(null, "", `#faq-${s.id}`); });
        src.append(a);
      });
      if (src.children.length) b.append(src);
    }
    if (r.support?.length) {
      const calls = el("div", "bubble__calls");
      r.support.forEach((c) => { const a = el("a", null, `${c.name} · ${c.number}`); a.href = `tel:${c.number}`; calls.append(a); });
      b.append(el("small", "bubble__meta", "If things feel heavy right now, you can talk to someone:"), calls);
    }
    const meta = r.mode === "ai" ? "AI answer from Mettafy's published facts"
      : offline ? "From our FAQ (assistant offline)"
      : r.kind !== "answer" ? ""
      : r.search === "semantic" ? "Found by AI search · our published answer" : "Our published answer";
    if (meta) b.append(el("small", "bubble__meta", meta));
    return b;
  };

  async function ask(q) {
    q = (q || "").trim().slice(0, 500);
    if (!q || busy) return;
    if (panel.hidden) openAsk();
    busy = true;
    sendBtn.disabled = true;
    input.value = "";
    chips.replaceChildren();
    log.append(el("div", "bubble bubble--me", q));
    const dots = el("div", "bubble bubble--ai bubble--typing");
    dots.append(el("i"), el("i"), el("i"));
    dots.setAttribute("aria-label", "Thinking");
    log.append(dots);
    scrollLog();
    track("ask_question");

    let result = null;
    let offline = false;
    try {
      const ctrl = new AbortController();
      const t = setTimeout(() => ctrl.abort(), 35000);
      const res = await fetch(`${config.apiBase}/site/ask`, {
        method: "POST",
        headers: { "Content-Type": "application/json", Accept: "application/json" },
        body: JSON.stringify({ question: q }),
        signal: ctrl.signal,
        credentials: "omit",
        mode: "cors",
      });
      clearTimeout(t);
      if (res.status === 429) result = { kind: "limit", answer: "You've asked a lot in a short time. Please wait a minute and try again." };
      else if (res.ok) result = await res.json();
      else throw new Error(String(res.status));
    } catch {
      offline = true;
      result = localAnswer(q);
    }
    dots.remove();
    log.append(renderAnswer(result, offline));
    if (result.suggestions?.length) setChips(result.suggestions);
    scrollLog();
    busy = false;
    sendBtn.disabled = false;
    input.focus();
  }

  form.addEventListener("submit", (e) => { e.preventDefault(); ask(input.value); });
  $("[data-ask-inline]")?.addEventListener("submit", (e) => {
    e.preventDefault();
    const f = e.currentTarget.elements.q;
    const q = f.value;
    f.value = "";
    openAsk();
    ask(q);
  });

  // Offline fallback: the same facts, ranked in the browser. Safety first.
  const CRISIS = /\b(suicid\w*|kill (my ?self|me)|end (my life|it all)|want(ed)? to die|self[- ]?harm|hurt(ing)? my ?self|overdose|no reason to live|better off dead)\b/i;
  const STOP = new Set("a an and are as at be but by can do does for from how i if in is it its me my of on or so that the their there this to was what when where which who why will with you your about any much get have has would could should tell please".split(" "));
  // "how much" reads as "price" (mirrors the backend).
  const words = (s) => (s.toLowerCase().replace(/\bhow\s+much\b/g, " price ").match(/[a-z0-9₹][a-z0-9₹-]*/g) || []).filter((w) => !STOP.has(w));
  const hit = (w, pool) => pool.includes(w) || (w.length >= 4 && pool.some((p) => p.length >= 4 && (p.startsWith(w.slice(0, 5)) || w.startsWith(p))));
  function localAnswer(q) {
    if (CRISIS.test(q)) {
      return { kind: "crisis", answer: "It sounds like things are really hard right now. You deserve support straight away. If you might be in danger, please call 112. For free, confidential support at any hour, call Tele-MANAS on 14416." };
    }
    const ws = [...new Set(words(q))];
    const ranked = kb.map((e) => {
      const qw = words(e.q);
      const aw = words(e.a);
      let s = 0;
      ws.forEach((w) => { if (hit(w, e.keywords)) s += 3; else if (hit(w, qw)) s += 1.5; else if (aw.includes(w)) s += 0.5; });
      return [s, e];
    }).filter(([s]) => s > 0).sort((a, b) => b[0] - a[0]);
    if (!ranked.length || ranked[0][0] < 2) {
      return { kind: "unknown", answer: "I can only answer questions about Mettafy: what it does, pricing, privacy, professionals and booking. Try one of these:", suggestions: kb.filter((e) => e.faq).slice(0, 4).map((e) => e.q) };
    }
    const top = ranked[0][0];
    const picked = ranked.slice(0, 3).filter(([s]) => s >= Math.max(2, top / 2)).map(([, e]) => e);
    return { kind: "answer", mode: "faq", answer: picked[0].a, sources: picked.map((e) => ({ id: e.id, q: e.q })) };
  }

  // ── Small helpers ──────────────────────────────────────────────────
  function el(tag, cls, text) {
    const n = document.createElement(tag);
    if (cls) n.className = cls;
    if (text != null) n.textContent = text;
    return n;
  }
  function wait(ms) { return new Promise((r) => setTimeout(r, ms)); }

  const year = $("[data-year]");
  if (year) year.textContent = String(new Date().getFullYear());
})();
