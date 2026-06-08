// splash.jsx — launch screen with the radiating-moment mark pulsing outward
const { useEffect: useEffectS } = React;

/* The radiating mark, sized to the splash. Static rings + a solid dot,
   with looping "broadcast" rings layered on via CSS. */
function RadiatingMark({ fg = "var(--accent)" }) {
  const cx = 50, cy = 50, dot = 9.5, maxR = 45, rings = 3;
  const base = [];
  for (let i = rings; i >= 1; i--) {
    const f = i / rings;
    const r = dot + 6 + (maxR - dot - 6) * f;
    const op = 0.9 - f * 0.62;
    const sw = 6 - f * 3.4;
    base.push(
      <circle key={i} cx={cx} cy={cy} r={r.toFixed(2)} stroke={fg}
        strokeWidth={sw.toFixed(2)} opacity={op.toFixed(2)} />
    );
  }
  return (
    <svg className="splash-mark" width="148" height="148" viewBox="0 0 100 100" fill="none">
      {/* looping broadcast pulses */}
      <circle className="pulse p1" cx={cx} cy={cy} r="16" stroke={fg} strokeWidth="3" fill="none" />
      <circle className="pulse p2" cx={cx} cy={cy} r="16" stroke={fg} strokeWidth="3" fill="none" />
      <circle className="pulse p3" cx={cx} cy={cy} r="16" stroke={fg} strokeWidth="3" fill="none" />
      {/* the static mark */}
      {base}
      <circle cx={cx} cy={cy} r={dot} fill={fg} />
    </svg>
  );
}

function Splash({ t, onDone }) {
  useEffectS(() => {
    const id = setTimeout(onDone, 2400);
    return () => clearTimeout(id);
  }, []);

  return (
    <div className="splash" onClick={onDone}>
      <div className="splash-center">
        <RadiatingMark />
        <div className="splash-word">shynaiy<span className="dot">.</span></div>
        <div className="splash-tag">{t.authTag}</div>
      </div>
      <div className="splash-foot">Qazaqstan</div>
    </div>
  );
}

Object.assign(window, { Splash });
