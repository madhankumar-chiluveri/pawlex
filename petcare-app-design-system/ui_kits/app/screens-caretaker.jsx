/* Pawlex — Caretaker (agent) screens */
const { Icon, Avatar, PetPhoto, Status, Stars, BottomNav, MapRoute } = window;

function CaretakerToday() {
  const jobs = [
    { time: '9:15', who: 'Bella', sub: 'Maya R. · Walk 30m', s: 'progress', tag: 'Now', pay: '$36' },
    { time: '11:30', who: 'Milo', sub: 'Maya R. · Daycare drop', s: 'assigned', tag: '', pay: '$78' },
    { time: '14:00', who: 'Cooper', sub: 'Dan L. · Walk 45m', s: 'assigned', tag: '', pay: '$48' },
    { time: '16:30', who: 'Luna', sub: 'Eve T. · Sitting 2h', s: 'assigned', tag: '', pay: '$60' },
  ];
  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <Avatar label="J" kind="gold" size={44} />
        <div className="grow"><div className="eyebrow">Tuesday, Jun 3</div><h1 className="sm">4 visits today</h1></div>
        <div className="iconbtn rel"><Icon name="bell" size={20} /><span className="dot-n"></span></div>
      </div>
      <div className="scr-body scroll">
        {/* today summary */}
        <div className="card" style={{ background: 'linear-gradient(135deg, var(--teal-700), var(--teal-900))', border: 'none', padding: 16, marginBottom: 18, color: '#fff' }}>
          <div className="row between">
            <div className="col">
              <span style={{ fontSize: 12, fontWeight: 700, opacity: 0.85, letterSpacing: '0.04em', textTransform: 'uppercase' }}>Projected today</span>
              <span style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 32, letterSpacing: '-0.02em' }}>$222</span>
            </div>
            <div className="col" style={{ alignItems: 'flex-end', gap: 6 }}>
              <span className="row" style={{ gap: 5, fontSize: 13, fontWeight: 700 }}><Icon name="clock" size={15} />3h 05m</span>
              <span className="row" style={{ gap: 5, fontSize: 13, fontWeight: 700, opacity: 0.9 }}><Icon name="footprints" size={15} />4.2 mi</span>
            </div>
          </div>
        </div>

        <div className="lbl" style={{ marginBottom: 8 }}>Schedule</div>
        <div className="col" style={{ gap: 10 }}>
          {jobs.map((j, i) => (
            <div key={i} className="card p" style={{ borderColor: j.s === 'progress' ? 'var(--gold-300)' : 'var(--border)', borderWidth: j.s === 'progress' ? 1.5 : 1 }}>
              <div className="row" style={{ gap: 12 }}>
                <div className="col" style={{ alignItems: 'center', minWidth: 46 }}>
                  <span style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 16, color: 'var(--text-strong)' }}>{j.time}</span>
                  <span className="muted" style={{ fontSize: 10 }}>{i < 2 ? 'AM' : 'PM'}</span>
                </div>
                <div style={{ width: 1, alignSelf: 'stretch', background: 'var(--divider)' }}></div>
                <PetPhoto size={44} radius={12} />
                <div className="grow">
                  <div className="row" style={{ gap: 7 }}>
                    <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 16, color: 'var(--text-strong)' }}>{j.who}</b>
                    {j.s === 'progress' && <Status s="progress" />}
                  </div>
                  <span className="muted" style={{ fontSize: 12.5 }}>{j.sub}</span>
                </div>
                <span className="price">{j.pay}</span>
              </div>
              {j.s === 'progress' && (
                <button className="b b-accent b-block" style={{ marginTop: 12 }}><Icon name="arrow-right" size={18} />Resume session</button>
              )}
            </div>
          ))}
        </div>
        <div style={{ height: 12 }}></div>
      </div>
      <BottomNav role="caretaker" active="today" />
    </div>
  );
}

function CaretakerActive() {
  const [secs, setSecs] = React.useState(1453);
  const [tasks, setTasks] = React.useState([
    { t: 'Confirm pick-up', done: true },
    { t: 'Start walk', done: true },
    { t: 'Fresh water', done: true },
    { t: 'Photo for Maya', done: false },
    { t: 'Drop-off & treat', done: false },
  ]);
  React.useEffect(() => {
    const id = setInterval(() => setSecs(s => s + 1), 1000);
    return () => clearInterval(id);
  }, []);
  const mm = String(Math.floor(secs / 60)).padStart(2, '0');
  const ss = String(secs % 60).padStart(2, '0');
  const done = tasks.filter(t => t.done).length;
  const toggle = i => setTasks(ts => ts.map((t, j) => j === i ? { ...t, done: !t.done } : t));

  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <div className="iconbtn"><Icon name="chevron-left" size={20} /></div>
        <div className="grow" style={{ textAlign: 'center' }}><div className="eyebrow">Active session</div><b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 17, color: 'var(--text-strong)' }}>Walking Bella</b></div>
        <Status s="progress" />
      </div>
      <div className="scr-body scroll">
        {/* timer hero */}
        <div className="card" style={{ textAlign: 'center', padding: '22px 16px', marginBottom: 14, background: 'var(--gold-50)', borderColor: 'var(--gold-200)' }}>
          <span className="lbl" style={{ color: 'var(--gold-800)' }}>Elapsed time</span>
          <div className="timer" style={{ fontSize: 56, lineHeight: 1, margin: '6px 0' }}>{mm}:{ss}</div>
          <span className="muted" style={{ fontSize: 13 }}>of 30:00 scheduled · $36.00</span>
          <div className="bar gold" style={{ marginTop: 14 }}><i style={{ width: Math.min(100, (secs / 1800) * 100) + '%' }}></i></div>
        </div>

        {/* live map mini */}
        <div className="card" style={{ overflow: 'hidden', marginBottom: 14 }}>
          <div className="map" style={{ height: 110 }}>
            <MapRoute progress={0.6} />
            <span className="maptag">Sharing live location</span>
            <span className="pin" style={{ left: '60%', top: '52%', background: 'var(--gold-500)', color: 'var(--warm-950)' }}><Icon name="navigation" size={13} /></span>
          </div>
        </div>

        {/* checklist */}
        <div className="row between" style={{ marginBottom: 4 }}>
          <div className="lbl">Tasks</div>
          <span className="muted" style={{ fontSize: 12.5, fontWeight: 700 }}>{done}/{tasks.length} done</span>
        </div>
        <div className="card p">
          {tasks.map((t, i) => (
            <div key={i} className={'task' + (t.done ? ' done' : '')} onClick={() => toggle(i)}>
              <span className="box">{t.done && <Icon name="check" size={15} stroke={3} />}</span>
              <div className="grow"><b>{t.t}</b></div>
              {!t.done && <Icon name="circle" size={18} stroke={2} style={{ color: 'var(--warm-300)' }} />}
            </div>
          ))}
        </div>

        <div className="row" style={{ gap: 10, marginTop: 14 }}>
          <button className="b b-outline" style={{ flex: 1 }}><Icon name="camera" size={18} />Add photo</button>
          <button className="b b-primary" style={{ flex: 1 }}><Icon name="flag" size={18} />End visit</button>
        </div>
        <div style={{ height: 12 }}></div>
      </div>
    </div>
  );
}

function CaretakerEarnings() {
  const week = [60, 95, 48, 222, 130, 78, 0];
  const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  const max = Math.max(...week);
  const rows = [
    { who: 'Bella · Walk', sub: 'Maya R. · 30 min', pay: '$36', s: 'completed' },
    { who: 'Cooper · Walk', sub: 'Dan L. · 45 min', pay: '$48', s: 'completed' },
    { who: 'Luna · Sitting', sub: 'Eve T. · 2 hr', pay: '$60', s: 'completed' },
  ];
  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <div className="grow"><div className="eyebrow">Earnings</div><h1 className="sm">This week</h1></div>
        <div className="iconbtn"><Icon name="download" size={20} /></div>
      </div>
      <div className="scr-body scroll">
        <div className="card p" style={{ marginBottom: 16 }}>
          <div className="row between" style={{ alignItems: 'flex-start' }}>
            <div className="col">
              <span className="lbl">Total earned</span>
              <span style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 34, color: 'var(--text-strong)', letterSpacing: '-0.02em' }}>$633</span>
            </div>
            <span className="bdg bdg-success" style={{ marginTop: 6 }}><Icon name="trending-up" size={13} />+14%</span>
          </div>
          <div className="row" style={{ alignItems: 'flex-end', gap: 8, height: 90, marginTop: 14 }}>
            {week.map((v, i) => (
              <div key={i} className="col" style={{ flex: 1, alignItems: 'center', gap: 6, height: '100%', justifyContent: 'flex-end' }}>
                <div style={{ width: '70%', height: Math.max(4, (v / max) * 72) + 'px', borderRadius: '6px 6px 0 0', background: i === 3 ? 'var(--gold-500)' : 'var(--teal-500)' }}></div>
                <span className="muted" style={{ fontSize: 11, fontWeight: 700 }}>{days[i]}</span>
              </div>
            ))}
          </div>
        </div>

        <div className="row" style={{ gap: 10, marginBottom: 16 }}>
          {[{ k: 'Visits', v: '17' }, { k: 'Hours', v: '14.5' }, { k: 'Rating', v: '4.9' }].map(x => (
            <div key={x.k} className="tile" style={{ flex: 1, textAlign: 'center' }}>
              <div className="v">{x.v}</div><div className="k">{x.k}</div>
            </div>
          ))}
        </div>

        <div className="lbl" style={{ marginBottom: 8 }}>Recent payouts</div>
        <div className="card" style={{ padding: '4px 16px' }}>
          {rows.map((r, i) => (
            <div key={i} className="lr">
              <span className="av" style={{ width: 38, height: 38, background: 'var(--success-50)', color: 'var(--success-700)', borderRadius: 10 }}><Icon name="check-check" size={18} /></span>
              <div className="grow"><b>{r.who}</b><span>{r.sub}</span></div>
              <span className="price" style={{ color: 'var(--success-700)' }}>+{r.pay}</span>
            </div>
          ))}
        </div>
        <div style={{ height: 12 }}></div>
      </div>
      <BottomNav role="caretaker" active="earn" />
    </div>
  );
}

Object.assign(window, { CaretakerToday, CaretakerActive, CaretakerEarnings });
