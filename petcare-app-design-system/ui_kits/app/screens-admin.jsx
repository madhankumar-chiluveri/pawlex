/* Pawlex — Admin screens */
const { Icon, Avatar, PetPhoto, Status, Stars, BottomNav, MapRoute } = window;

function AdminDashboard() {
  const stats = [
    { ic: 'footprints', bg: 'var(--brand-subtle)', c: 'var(--brand-text)', v: '48', k: 'Visits today', d: '+12%' },
    { ic: 'wallet', bg: 'var(--gold-100)', c: 'var(--gold-800)', v: '$1,284', k: 'Billed today', d: '+8%' },
    { ic: 'briefcase', bg: 'var(--success-50)', c: 'var(--success-700)', v: '12', k: 'Active caretakers', d: '' },
    { ic: 'hand', bg: 'var(--info-50)', c: 'var(--info-700)', v: '5', k: 'Open requests', d: 'New' },
  ];
  const live = [
    { pet: 'Bella', who: 'Jordan P.', task: 'Walk', s: 'progress', meta: '24:13' },
    { pet: 'Rex', who: 'Sam K.', task: 'Walk', s: 'progress', meta: '08:40' },
    { pet: 'Milo', who: 'Priya N.', task: 'Daycare', s: 'assigned', meta: '11:30' },
    { pet: 'Coco', who: '—', task: 'Walk', s: 'requested', meta: 'Needs caretaker' },
  ];
  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <Avatar label="A" kind="ink" size={44} />
        <div className="grow"><div className="eyebrow">Operations · Downtown</div><h1 className="sm">Dashboard</h1></div>
        <div className="iconbtn rel"><Icon name="bell" size={20} /><span className="dot-n"></span></div>
      </div>
      <div className="scr-body scroll">
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10, marginBottom: 18 }}>
          {stats.map((s, i) => (
            <div key={i} className="tile">
              <div className="row between" style={{ alignItems: 'flex-start' }}>
                <span className="ic" style={{ background: s.bg, color: s.c }}><Icon name={s.ic} size={18} /></span>
                {s.d && <span className={'bdg ' + (s.d === 'New' ? 'bdg-warning' : 'bdg-success')} style={{ fontSize: 10 }}>{s.d}</span>}
              </div>
              <div className="v">{s.v}</div>
              <div className="k">{s.k}</div>
            </div>
          ))}
        </div>

        <div className="row between" style={{ marginBottom: 8 }}>
          <div className="lbl">Live &amp; upcoming visits</div>
          <span className="muted" style={{ fontSize: 12.5, fontWeight: 700, color: 'var(--brand-text)' }}>View all</span>
        </div>
        <div className="card" style={{ padding: '4px 16px' }}>
          {live.map((l, i) => (
            <div key={i} className="lr">
              <PetPhoto size={40} radius={11} />
              <div className="grow">
                <b>{l.pet} · {l.task}</b>
                <span>{l.who === '—' ? 'Unassigned' : l.who}</span>
              </div>
              <div className="col" style={{ alignItems: 'flex-end', gap: 5 }}>
                <Status s={l.s} />
                <span className="muted" style={{ fontSize: 11.5, fontVariantNumeric: 'tabular-nums' }}>{l.meta}</span>
              </div>
            </div>
          ))}
        </div>

        <button className="b b-primary b-block" style={{ marginTop: 14 }}><Icon name="user-check" size={18} />Assign open requests (5)</button>
        <div style={{ height: 12 }}></div>
      </div>
      <BottomNav role="admin" active="dash" />
    </div>
  );
}

function AdminAssign() {
  const caretakers = [
    { n: 'Jordan P.', r: 4.9, dist: '0.8 mi', free: 'Free now', rate: 24, busy: false },
    { n: 'Priya N.', r: 4.8, dist: '1.2 mi', free: 'Free at 11:00', rate: 22, busy: false },
    { n: 'Sam K.', r: 4.7, dist: '2.0 mi', free: 'On a visit', rate: 20, busy: true },
  ];
  const [sel, setSel] = React.useState(0);
  const [dur, setDur] = React.useState(30);
  const price = (caretakers[sel].rate * (dur / 30)).toFixed(0);

  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <div className="iconbtn"><Icon name="chevron-left" size={20} /></div>
        <div className="grow"><div className="eyebrow">Open request · #4827</div><b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 18, color: 'var(--text-strong)' }}>Assign caretaker</b></div>
        <Status s="requested" />
      </div>
      <div className="scr-body scroll">
        {/* request summary */}
        <div className="card p" style={{ marginBottom: 16 }}>
          <div className="row">
            <PetPhoto size={48} radius={13} />
            <div className="grow col">
              <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 16, color: 'var(--text-strong)' }}>Coco · Walk</b>
              <span className="muted" style={{ fontSize: 12.5 }}>Client: Dan L. · Today 4:00 PM</span>
            </div>
          </div>
          <div className="row wrap" style={{ marginTop: 10, gap: 6 }}>
            <span className="bdg bdg-teal"><span className="d" style={{ background: 'var(--teal-600)' }}></span>Dog · 12 kg</span>
            <span className="bdg bdg-warning">Pulls on leash</span>
            <span className="bdg bdg-neutral">Quiet streets</span>
          </div>
        </div>

        <div className="lbl" style={{ marginBottom: 8 }}>Available caretakers</div>
        <div className="col" style={{ gap: 10, marginBottom: 16 }}>
          {caretakers.map((c, i) => (
            <div key={i} onClick={() => !c.busy && setSel(i)}
              className="card p"
              style={{ cursor: c.busy ? 'not-allowed' : 'pointer', opacity: c.busy ? 0.55 : 1, borderColor: sel === i ? 'var(--brand)' : 'var(--border)', borderWidth: sel === i ? 2 : 1, padding: 14 }}>
              <div className="row">
                <Avatar label={c.n[0]} kind={i % 2 ? 'gold' : ''} size={44} />
                <div className="grow" style={{ minWidth: 0 }}>
                  <div className="row" style={{ gap: 6, flexWrap: 'nowrap' }}>
                    <b style={{ fontFamily: 'var(--font-display)', fontWeight: 800, fontSize: 15, color: 'var(--text-strong)', whiteSpace: 'nowrap' }}>{c.n}</b>
                    <span className="row" style={{ gap: 3 }}><Icon name="star" size={12} fill style={{ color: 'var(--gold-500)' }} /><span className="muted" style={{ fontSize: 12.5, fontWeight: 700 }}>{c.r}</span></span>
                  </div>
                  <span className="muted" style={{ fontSize: 12.5 }}>{c.dist} away · ${c.rate}/30m</span>
                </div>
                <div className="col" style={{ alignItems: 'flex-end', gap: 6 }}>
                  <span className={'bdg ' + (c.busy ? 'bdg-neutral' : 'bdg-success')}>{c.free}</span>
                  {sel === i && !c.busy && <span className="av" style={{ width: 22, height: 22, background: 'var(--brand)', color: '#fff' }}><Icon name="check" size={14} stroke={3} /></span>}
                </div>
              </div>
            </div>
          ))}
        </div>

        {/* duration */}
        <div className="lbl" style={{ marginBottom: 8 }}>Duration</div>
        <div className="seg" style={{ width: '100%', marginBottom: 16 }}>
          {[30, 45, 60].map(d => (
            <button key={d} className={dur === d ? 'on' : ''} onClick={() => setDur(d)}>{d} min</button>
          ))}
        </div>
      </div>

      {/* sticky footer */}
      <div style={{ padding: '14px 18px 30px', borderTop: '1px solid var(--border)', background: 'var(--bg-surface)' }}>
        <div className="row between" style={{ marginBottom: 12 }}>
          <div className="col">
            <span className="lbl" style={{ fontSize: 10 }}>Total price</span>
            <span style={{ fontFamily: 'var(--font-display)', fontWeight: 900, fontSize: 26, color: 'var(--text-strong)' }}>${price}</span>
          </div>
          <div className="col" style={{ alignItems: 'flex-end' }}>
            <span className="muted" style={{ fontSize: 12.5 }}>{caretakers[sel].n} · {dur} min</span>
            <span className="muted" style={{ fontSize: 12.5 }}>Today 4:00–{dur === 30 ? '4:30' : dur === 45 ? '4:45' : '5:00'} PM</span>
          </div>
        </div>
        <button className="b b-primary b-block b-lg"><Icon name="user-check" size={19} />Assign &amp; notify {caretakers[sel].n.split(' ')[0]}</button>
      </div>
    </div>
  );
}

function AdminClients() {
  const clients = [
    { n: 'Maya R.', pets: 'Bella, Milo', visits: 18, plan: 'Premium' },
    { n: 'Dan L.', pets: 'Coco', visits: 6, plan: '' },
    { n: 'Eve T.', pets: 'Luna, Rex', visits: 24, plan: 'Premium' },
    { n: 'Marco S.', pets: 'Pepper', visits: 3, plan: '' },
  ];
  return (
    <div className="scr">
      <div className="pad-top"></div>
      <div className="appbar">
        <div className="grow"><div className="eyebrow">Directory</div><h1 className="sm">Clients &amp; pets</h1></div>
        <div className="iconbtn"><Icon name="plus" size={22} /></div>
      </div>
      <div className="scr-body scroll">
        <div className="input" style={{ display: 'flex', alignItems: 'center', gap: 10, background: 'var(--bg-surface)', border: '1.5px solid var(--border-strong)', borderRadius: 14, padding: '11px 14px', marginBottom: 16 }}>
          <Icon name="search" size={18} style={{ color: 'var(--text-muted)' }} />
          <span className="muted" style={{ fontSize: 15 }}>Search clients, pets…</span>
        </div>
        <div className="card" style={{ padding: '4px 16px' }}>
          {clients.map((c, i) => (
            <div key={i} className="lr">
              <Avatar label={c.n[0]} size={42} />
              <div className="grow">
                <div className="row" style={{ gap: 7 }}>
                  <b>{c.n}</b>
                  {c.plan && <span className="bdg bdg-gold" style={{ fontSize: 10 }}>{c.plan}</span>}
                </div>
                <span>{c.pets} · {c.visits} visits</span>
              </div>
              <Icon name="chevron-right" size={20} style={{ color: 'var(--text-muted)' }} />
            </div>
          ))}
        </div>
        <div style={{ height: 12 }}></div>
      </div>
      <BottomNav role="admin" active="clients" />
    </div>
  );
}

Object.assign(window, { AdminDashboard, AdminAssign, AdminClients });
