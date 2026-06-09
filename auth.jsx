// auth.jsx — Onboarding carousel + Auth (Apple / Google / email)
const { useState: useStateA } = React;

/* ── Onboarding ───────────────────────────────────────── */
function Onboarding({ t, onDone }) {
  const [i, setI] = useStateA(0);
  const slides = t.ob;
  const last = i === slides.length - 1;

  // a distinct visual per slide
  const visuals = [
    { back: "assets/photos/trees.jpg", selfie: "assets/photos/selfie-man.png", chip: "12:41" },
    { back: "assets/photos/livingroom.png", selfie: "assets/photos/p3.png", chip: "08:12" },
    { back: "assets/photos/p4.png", selfie: "assets/photos/p1.png", chip: "19:30" },
  ];
  const v = visuals[i];

  return (
    <div className="onb">
      <div className="onb-top">
        <div className="wordmark">shynaiy<span className="dot">.</span></div>
        {!last && <button className="onb-skip" onClick={onDone}>{t.obSkip}</button>}
      </div>

      <div className="onb-stage">
        <div className="onb-card rise" key={i}>
          <img className="onb-back" src={v.back} alt="" />
          <img className="onb-selfie" src={v.selfie} alt="" />
          <div className="dual-shade" />
          <span className="onb-chip"><I.bolt width="13" /> {v.chip}</span>
        </div>
      </div>

      <div className="onb-copy" key={"c" + i}>
        <h2>{slides[i].h}</h2>
        <p>{slides[i].s}</p>
      </div>

      <div className="onb-dots">
        {slides.map((_, k) => (
          <span key={k} className={"onb-dot" + (k === i ? " on" : "")} onClick={() => setI(k)} />
        ))}
      </div>

      <div className="onb-actions">
        <button className="btn-primary" onClick={() => (last ? onDone() : setI(i + 1))}>
          {last ? t.obStart : t.obNext}
        </button>
      </div>
    </div>
  );
}

/* ── Auth ─────────────────────────────────────────────── */
function Auth({ t, onAuthed }) {
  const [view, setView] = useStateA("main"); // main | email
  const [email, setEmail] = useStateA("");
  const [pass, setPass] = useStateA("");

  if (view === "email") {
    return (
      <div className="auth email-view">
        <div className="auth-bar">
          <button className="icon-btn" onClick={() => setView("main")} aria-label="back"><I.back /></button>
        </div>
        <div className="email-body">
          <h2 className="auth-h">{t.emailTitle}</h2>
          <p className="auth-p">{t.emailSub}</p>

          <label className="field-label">{t.emailLabel}</label>
          <div className="auth-field">
            <I.mail width="18" height="18" />
            <input
              className="auth-input"
              type="email"
              inputMode="email"
              autoCapitalize="none"
              placeholder={t.emailPh}
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              autoFocus
            />
          </div>

          <label className="field-label">{t.passLabel}</label>
          <div className="auth-field">
            <I.lock width="18" height="18" />
            <input
              className="auth-input"
              type="password"
              placeholder={t.passPh}
              value={pass}
              onChange={(e) => setPass(e.target.value)}
            />
          </div>
        </div>
        <div className="auth-actions">
          <button className="btn-primary" onClick={onAuthed}>{t.emailCont}</button>
          <p className="auth-terms">{t.authTerms}</p>
        </div>
      </div>
    );
  }

  return (
    <div className="auth">
      <div className="auth-hero">
        <div className="auth-logo">shynaiy<span className="dot">.</span></div>
        <p className="auth-tag">{t.authTag}</p>
      </div>

      <div className="auth-actions">
        <button className="auth-btn apple" onClick={onAuthed}>
          <I.apple width="20" height="20" /> {t.contApple}
        </button>
        <button className="auth-btn google" onClick={onAuthed}>
          <I.google width="20" height="20" /> {t.contGoogle}
        </button>

        <div className="auth-sep"><span>{t.authOr}</span></div>

        <button className="auth-btn ghost" onClick={() => setView("email")}>
          <I.mail width="20" height="20" /> {t.contEmail}
        </button>

        <p className="auth-terms">{t.authTerms}</p>
      </div>
    </div>
  );
}

Object.assign(window, { Onboarding, Auth });
