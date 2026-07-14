/* Pawlex app — shared primitives. Exposes to window for the screen files. */

function Icon({ name, size = 20, stroke = 2.25, fill = false, className = '', style = {} }) {
  const ref = React.useRef(null);
  React.useEffect(() => {
    const host = ref.current;
    if (!host || !window.lucide) return;
    host.innerHTML = '<i data-lucide="' + name + '"></i>';
    window.lucide.createIcons();
    const svg = host.querySelector('svg');
    if (svg) {
      svg.setAttribute('width', size);
      svg.setAttribute('height', size);
      svg.style.strokeWidth = stroke;
      if (fill) { svg.setAttribute('fill', 'currentColor'); svg.setAttribute('stroke', 'none'); }
    }
  }, [name, size, stroke, fill]);
  return <span ref={ref} className={className} style={{ display: 'inline-flex', alignItems: 'center', justifyContent: 'center', width: size, height: size, flexShrink: 0, ...style }} />;
}

function Avatar({ label, kind = '', size = 44, sq = false, style = {} }) {
  return (
    <span className={'av ' + kind + (sq ? ' sq' : '')} style={{ width: size, height: size, fontSize: size * 0.4, ...style }}>{label}</span>
  );
}

function PetPhoto({ size = 56, label = 'pet', radius = 14, style = {} }) {
  return (
    <span className="ph" style={{ width: size, height: size, borderRadius: radius, flexShrink: 0, flexDirection: 'column', ...style }}>
      <Icon name="image" size={Math.min(22, size * 0.34)} />
    </span>
  );
}

const STATUS = {
  requested: { cls: 'st-requested', label: 'Requested' },
  assigned: { cls: 'st-assigned', label: 'Assigned' },
  progress: { cls: 'st-progress', label: 'In progress' },
  completed: { cls: 'st-completed', label: 'Completed' },
  cancelled: { cls: 'st-cancelled', label: 'Cancelled' },
};
function Status({ s, label }) {
  const v = STATUS[s] || STATUS.requested;
  return <span className={'st ' + v.cls}><span className="d"></span>{label || v.label}</span>;
}

function Stars({ value = 5, size = 14 }) {
  return (
    <span className="stars">
      {[1, 2, 3, 4, 5].map(i => (
        <Icon key={i} name="star" size={size} fill className={i <= Math.round(value) ? '' : 'e'} />
      ))}
    </span>
  );
}

function BottomNav({ role, active }) {
  const sets = {
    parent: [
      { id: 'home', icon: 'house', label: 'Home' },
      { id: 'pets', icon: 'paw-print', label: 'My pets' },
      { id: 'book', icon: 'plus', label: '', fab: true },
      { id: 'history', icon: 'clock', label: 'History' },
      { id: 'profile', icon: 'user', label: 'Account' },
    ],
    caretaker: [
      { id: 'today', icon: 'calendar-check', label: 'Today' },
      { id: 'map', icon: 'map-pin', label: 'Map' },
      { id: 'jobs', icon: 'list-checks', label: 'Jobs' },
      { id: 'earn', icon: 'wallet', label: 'Earnings' },
      { id: 'profile', icon: 'user', label: 'Me' },
    ],
    admin: [
      { id: 'dash', icon: 'layout-dashboard', label: 'Dashboard' },
      { id: 'assign', icon: 'user-check', label: 'Assign' },
      { id: 'add', icon: 'plus', label: '', fab: true },
      { id: 'clients', icon: 'users', label: 'Clients' },
      { id: 'team', icon: 'briefcase', label: 'Team' },
    ],
  };
  const items = sets[role] || sets.parent;
  return (
    <div className="bnav">
      {items.map(it => it.fab ? (
        <div key={it.id} className="item" style={{ flex: 0 }}>
          <div className="fab"><Icon name={it.icon} size={26} stroke={2.5} /></div>
        </div>
      ) : (
        <div key={it.id} className={'item' + (active === it.id ? ' on' : '')}>
          <Icon name={it.icon} size={23} stroke={active === it.id ? 2.5 : 2.1} />
          <span>{it.label}</span>
        </div>
      ))}
    </div>
  );
}

/* a small route line for the map placeholder (kept intentionally simple) */
function MapRoute({ progress = 0.6 }) {
  return (
    <svg className="route" viewBox="0 0 360 240" preserveAspectRatio="none" fill="none">
      <path d="M40 200 C 90 150, 70 110, 130 100 S 230 120, 250 70 320 50, 330 40"
        stroke="var(--warm-300)" strokeWidth="5" strokeLinecap="round" strokeDasharray="2 12" />
      <path d="M40 200 C 90 150, 70 110, 130 100 S 230 120, 250 70 320 50, 330 40"
        stroke="var(--teal-600)" strokeWidth="5" strokeLinecap="round" strokeDasharray="800"
        strokeDashoffset={800 - 800 * progress} />
    </svg>
  );
}

Object.assign(window, { Icon, Avatar, PetPhoto, Status, Stars, BottomNav, MapRoute });
