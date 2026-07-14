/* Pawlex — Pet Parent (Client) screens */
const { Icon, Avatar, PetPhoto, Status, Stars, BottomNav, MapRoute } = window;

function ParentHome() {
  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <Avatar label="M" size={44} />
        <div className="grow">
          <div className="eyebrow">Good morning</div>
          <h1>Maya R.</h1>
        </div>
        <div className="iconbtn rel"><Icon name="bell" size={20} /><span className="dot-n"></span></div>
      </div>

      <div className="scr-body scroll">
        {/* LIVE visit */}
        <div className="lbl" style={{ marginBottom: 8 }}>Happening now</div>
        <div className="card" style={{ overflow: 'hidden', marginBottom: 18 }}>
          <div className="map" style={{ height: 132 }}>
            <MapRoute progress={0.55} />
            <span className="maptag">LIVE · 0.9 mi walked</span>
            <span className="pin" style={{ left: '14%', top: '82%', background: 'var(--teal-700)', color: '#fff' }}><Icon name="dog" size={15} /></span>
            <span className="pin" style={{ left: '88%', top: '22%', background: 'var(--gold-500)', color: 'var(--warm-950)' }}><Icon name="flag" size={14} /></span>
          </div>
          <div className="p" style={{ padding: 14 }}>
            <div className="row between">
              <div className="row">
                <Avatar label="J" kind="gold" size={40} />
                <div className="col">
                  <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 15, color: 'var(--text-strong)' }}>Jordan is walking Bella</b>
                  <span className="muted" style={{ fontSize: 12.5 }}>Started 9:18 AM · 30 min walk</span>
                </div>
              </div>
              <Status s="progress" />
            </div>
            <div className="row" style={{ marginTop: 14, gap: 10 }}>
              <button className="b b-primary" style={{ flex: 1 }}><Icon name="map-pin" size={18} />Track live</button>
              <button className="iconbtn" style={{ width: 46, height: 46 }}><Icon name="message-circle" size={20} /></button>
              <button className="iconbtn" style={{ width: 46, height: 46 }}><Icon name="phone" size={20} /></button>
            </div>
          </div>
        </div>

        {/* My pets */}
        <div className="row between" style={{ marginBottom: 8 }}>
          <div className="lbl">My pets</div>
          <span className="muted" style={{ fontSize: 12.5, fontWeight: 700, color: 'var(--brand-text)' }}>See all</span>
        </div>
        <div className="row" style={{ gap: 12, marginBottom: 18 }}>
          {[{ n: 'Bella', d: 'Golden Retriever', t: 'Dog' }, { n: 'Milo', d: 'Tabby cat · 2y', t: 'Cat' }].map(p => (
            <div key={p.n} className="card p" style={{ flex: 1, padding: 14 }}>
              <PetPhoto size={52} radius={14} />
              <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 16, color: 'var(--text-strong)', marginTop: 10, display: 'block' }}>{p.n}</b>
              <span className="muted" style={{ fontSize: 12 }}>{p.d}</span>
              <div style={{ marginTop: 8 }}><span className={'bdg ' + (p.t === 'Dog' ? 'bdg-teal' : 'bdg-neutral')}>{p.t}</span></div>
            </div>
          ))}
        </div>

        {/* Upcoming */}
        <div className="lbl" style={{ marginBottom: 8 }}>Upcoming</div>
        <div className="card p" style={{ marginBottom: 8 }}>
          <div className="row between">
            <div className="row">
              <div className="col" style={{ alignItems: 'center', background: 'var(--brand-subtle)', borderRadius: 12, padding: '8px 12px', minWidth: 54 }}>
                <span style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 20, color: 'var(--teal-800)', lineHeight: 1 }}>14</span>
                <span style={{ fontSize: 11, fontWeight: 700, color: 'var(--teal-700)' }}>JUN</span>
              </div>
              <div className="col">
                <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 15, color: 'var(--text-strong)' }}>Daycare · Milo</b>
                <span className="muted" style={{ fontSize: 12.5 }}>10:00 AM – 4:00 PM</span>
              </div>
            </div>
            <Status s="assigned" />
          </div>
        </div>
        <div className="card p">
          <div className="row between">
            <div className="row">
              <div className="col" style={{ alignItems: 'center', background: 'var(--warm-100)', borderRadius: 12, padding: '8px 12px', minWidth: 54 }}>
                <span style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 20, color: 'var(--warm-700)', lineHeight: 1 }}>16</span>
                <span style={{ fontSize: 11, fontWeight: 700, color: 'var(--warm-600)' }}>JUN</span>
              </div>
              <div className="col">
                <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 15, color: 'var(--text-strong)' }}>Evening walk · Bella</b>
                <span className="muted" style={{ fontSize: 12.5 }}>6:00 PM · Awaiting caretaker</span>
              </div>
            </div>
            <Status s="requested" />
          </div>
        </div>
        <div style={{ height: 12 }}></div>
      </div>

      <BottomNav role="parent" active="home" />
    </div>
  );
}

function ParentTracking() {
  const [tasks] = React.useState([
    { t: 'Pick-up confirmed', s: '9:18 AM', done: true },
    { t: 'Walk started', s: '9:20 AM', done: true },
    { t: 'Water break', s: '9:34 AM', done: true },
    { t: 'Drop-off & treat', s: 'Pending', done: false },
  ]);
  return (
    <div className="scr">
      {/* full-bleed map */}
      <div className="map" style={{ height: 360, flexShrink: 0 }}>
        <MapRoute progress={0.62} />
        <span className="maptag" style={{ top: 60 }}>LIVE TRACKING · updated 4s ago</span>
        <span className="pin" style={{ left: '16%', top: '78%', background: 'var(--teal-700)', color: '#fff' }}><Icon name="flag" size={13} /></span>
        <span className="pin" style={{ left: '60%', top: '54%', background: 'var(--gold-500)', color: 'var(--warm-950)', width: 38, height: 38 }}><Icon name="dog" size={18} /></span>
        <div style={{ position: 'absolute', top: 56, left: 18 }} className="iconbtn"><Icon name="chevron-left" size={20} /></div>
      </div>

      {/* sheet */}
      <div style={{ flex: 1, background: 'var(--bg-surface)', borderRadius: '24px 24px 0 0', marginTop: -24, position: 'relative', boxShadow: 'var(--shadow-lg)', overflowY: 'auto', padding: '14px 18px 24px' }}>
        <div style={{ width: 38, height: 4, borderRadius: 99, background: 'var(--warm-300)', margin: '0 auto 14px' }}></div>
        <div className="row between">
          <div className="row">
            <Avatar label="J" kind="gold" size={48} />
            <div className="col">
              <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 17, color: 'var(--text-strong)' }}>Jordan P.</b>
              <span className="row" style={{ gap: 5 }}><Stars value={5} size={13} /><span className="muted" style={{ fontSize: 12.5 }}>4.9 · walking Bella</span></span>
            </div>
          </div>
          <Status s="progress" />
        </div>

        <div className="row" style={{ gap: 10, marginTop: 16 }}>
          {[{ k: 'Elapsed', v: '24:13', m: true }, { k: 'Distance', v: '0.9 mi' }, { k: 'Pace', v: '18:04' }].map(x => (
            <div key={x.k} className="card flat" style={{ flex: 1, background: 'var(--warm-100)', border: '1px solid var(--border)', borderRadius: 14, padding: '10px 12px' }}>
              <div className="lbl" style={{ fontSize: 10 }}>{x.k}</div>
              <div className={x.m ? 'timer' : ''} style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 19, color: 'var(--text-strong)', marginTop: 2 }}>{x.v}</div>
            </div>
          ))}
        </div>

        <div className="lbl" style={{ margin: '18px 0 4px' }}>Visit timeline</div>
        <div>
          {tasks.map((t, i) => (
            <div key={i} className={'task' + (t.done ? ' done' : '')}>
              <span className="box" style={t.done ? {} : { borderStyle: 'dashed' }}>{t.done && <Icon name="check" size={15} stroke={3} />}</span>
              <div className="grow"><b>{t.t}</b></div>
              <small className="muted">{t.s}</small>
            </div>
          ))}
        </div>

        <div className="row" style={{ gap: 10, marginTop: 16 }}>
          <button className="b b-primary b-block" style={{ flex: 1 }}><Icon name="message-circle" size={18} />Message</button>
          <button className="b b-outline" style={{ flex: 1 }}><Icon name="phone" size={18} />Call</button>
        </div>
      </div>
    </div>
  );
}

function ParentHistory() {
  const rows = [
    { d: 'Jun 2', who: 'Jordan P.', task: 'Walk · 30 min', pet: 'Bella', price: '$36', r: 5, s: 'completed' },
    { d: 'May 31', who: 'Priya N.', task: 'Daycare · 6 hr', pet: 'Milo', price: '$78', r: 5, s: 'completed' },
    { d: 'May 28', who: 'Jordan P.', task: 'Walk · 45 min', pet: 'Bella', price: '$48', r: 4, s: 'completed' },
    { d: 'May 24', who: 'Sam K.', task: 'Sitting · 2 hr', pet: 'Bella', price: '$60', r: 5, s: 'completed' },
    { d: 'May 20', who: 'Priya N.', task: 'Walk · 30 min', pet: 'Milo', price: '$36', r: 0, s: 'cancelled' },
  ];
  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <div className="grow"><div className="eyebrow">Care history</div><h1>All visits</h1></div>
        <div className="iconbtn"><Icon name="sliders-horizontal" size={20} /></div>
      </div>
      <div className="scr-body scroll">
        <div className="row" style={{ gap: 10, marginBottom: 16 }}>
          <div className="card flat" style={{ flex: 1, border: '1px solid var(--border)', borderRadius: 16, padding: 14 }}>
            <div className="lbl" style={{ fontSize: 10 }}>This month</div>
            <div style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 24, color: 'var(--text-strong)' }}>18 visits</div>
          </div>
          <div className="card flat" style={{ flex: 1, border: '1px solid var(--border)', borderRadius: 16, padding: 14 }}>
            <div className="lbl" style={{ fontSize: 10 }}>Total spent</div>
            <div style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 24, color: 'var(--text-strong)' }}>$642</div>
          </div>
        </div>

        <div className="seg" style={{ width: '100%', marginBottom: 8 }}>
          <button className="on">All</button><button>Bella</button><button>Milo</button>
        </div>

        <div className="card" style={{ padding: '4px 16px' }}>
          {rows.map((r, i) => (
            <div key={i} className="lr">
              <Avatar label={r.who[0]} kind={i % 2 ? 'gold' : ''} size={40} />
              <div className="grow">
                <b>{r.who}</b>
                <span>{r.task} · {r.pet}</span>
                {r.s === 'completed'
                  ? <div style={{ marginTop: 3 }}><Stars value={r.r} size={12} /></div>
                  : <div style={{ marginTop: 3 }}><Status s="cancelled" /></div>}
              </div>
              <div className="col" style={{ alignItems: 'flex-end', gap: 4 }}>
                <span className="price" style={{ color: r.s === 'cancelled' ? 'var(--text-muted)' : 'var(--text-strong)', textDecoration: r.s === 'cancelled' ? 'line-through' : 'none' }}>{r.price}</span>
                <span className="muted" style={{ fontSize: 11.5 }}>{r.d}</span>
              </div>
            </div>
          ))}
        </div>
        <div style={{ height: 12 }}></div>
      </div>
      <BottomNav role="parent" active="history" />
    </div>
  );
}

Object.assign(window, { ParentHome, ParentTracking, ParentHistory });
