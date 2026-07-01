<?php echo view('layouts/header'); ?>
<?php echo view('layouts/sidebar'); ?>

<style>
/* ── Online Orders Dashboard ──────────────────────────────────────── */
:root {
  --c-pending:   #D97706;
  --c-accepted:  #2563EB;
  --c-preparing: #7C3AED;
  --c-ready:     #0D9488;
  --c-completed: var(--success-green);
  --c-cancelled: var(--warning-red);
}

.oo-wrap { 
  animation: dashboardFade 0.7s ease both;
}

/* Summary Cards (using stat-card design tokens) */
.oo-summary { 
  display: grid; 
  grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); 
  gap: 16px; 
  margin-bottom: 28px; 
}
.stat-card.s-pending   { background: linear-gradient(135deg, #F59E0B 0%, var(--dark-black) 100%); }
.stat-card.s-accepted  { background: linear-gradient(135deg, #3B82F6 0%, var(--dark-black) 100%); }
.stat-card.s-preparing { background: linear-gradient(135deg, #8B5CF6 0%, var(--dark-black) 100%); }
.stat-card.s-ready     { background: linear-gradient(135deg, #14B8A6 0%, var(--dark-black) 100%); }
.stat-card.s-completed { background: linear-gradient(135deg, var(--primary-green) 0%, var(--dark-black) 100%); }
.stat-card.s-sales     { background: linear-gradient(135deg, #EF4444 0%, var(--dark-black) 100%); }

/* Tabs */
.oo-tabs { 
  display: flex; 
  gap: 10px; 
  flex-wrap: wrap; 
  margin-bottom: 24px; 
}
.oo-tab {
  padding: 8px 20px;
  border-radius: 100px;
  font-size: 13px;
  font-weight: 700;
  cursor: pointer;
  border: 1px solid rgba(138, 165, 1, 0.2);
  color: var(--text-dark);
  background: #fff;
  box-shadow: 0 4px 10px rgba(43, 27, 23, 0.03);
  transition: all .2s ease;
}
.oo-tab:hover { 
  background: var(--accent-light); 
  border-color: var(--primary-green); 
}
.oo-tab.active { 
  color: var(--text-light); 
  border-color: transparent;
}
.oo-tab.active[data-s="all"]       { background: var(--dark-black); border-color: var(--dark-black); }
.oo-tab.active[data-s="pending"]   { background: #D97706; border-color: #D97706; }
.oo-tab.active[data-s="accepted"]  { background: #2563EB; border-color: #2563EB; }
.oo-tab.active[data-s="preparing"] { background: #7C3AED; border-color: #7C3AED; }
.oo-tab.active[data-s="ready"]     { background: #0D9488; border-color: #0D9488; }
.oo-tab.active[data-s="completed"] { background: var(--primary-green); border-color: var(--primary-green); }
.oo-tab.active[data-s="cancelled"] { background: var(--warning-red); border-color: var(--warning-red); }

.oo-tab .tab-count {
  display: inline-flex; 
  align-items: center; 
  justify-content: center;
  min-width: 20px; 
  height: 20px; 
  border-radius: 50%;
  font-size: 11px; 
  font-weight: 800;
  background: rgba(0, 0, 0, 0.08);
  margin-left: 8px;
  padding: 0 4px;
}
.oo-tab.active .tab-count {
  background: rgba(255, 255, 255, 0.22);
}

/* Badge (Sidebar/Bell) */
.oo-badge {
  position: absolute; 
  top: -6px; 
  right: -6px;
  background: var(--warning-red);
  color: #fff; 
  font-size: 10px; 
  font-weight: 800;
  min-width: 18px; 
  height: 18px; 
  border-radius: 90px;
  display: flex; 
  align-items: center; 
  justify-content: center;
  padding: 0 4px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.2);
  display: none;
}
.oo-badge.show { display: flex; }

/* Cards grid */
.oo-grid { 
  display: grid; 
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); 
  gap: 20px; 
}

/* Order Card */
.oo-card {
  background: #fff;
  border: 1px solid rgba(138, 165, 1, 0.15);
  border-radius: 20px;
  padding: 22px;
  box-shadow: 0 10px 30px rgba(43, 27, 23, 0.05);
  transition: all 0.28s ease;
  position: relative;
  overflow: hidden;
  color: var(--text-dark);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}
.oo-card:hover { 
  transform: translateY(-5px); 
  box-shadow: 0 16px 36px rgba(43, 27, 23, 0.12); 
  border-color: var(--primary-green);
}
.oo-card.is-pending { 
  border-color: rgba(217, 119, 6, 0.4); 
}
.oo-card.is-pending::before {
  content: '';
  position: absolute; 
  top: 0; left: 0; right: 0;
  height: 4px;
  background: #D97706;
  animation: pulse-bar 2s ease-in-out infinite;
}
@keyframes pulse-bar { 0%,100%{opacity:1} 50%{opacity:.3} }

.oo-card-head { 
  display: flex; 
  justify-content: space-between; 
  align-items: flex-start; 
  margin-bottom: 16px; 
}
.oo-order-no  { 
  font-size: 17px; 
  font-weight: 800; 
  color: var(--text-dark); 
}
.oo-time      { 
  font-size: 12px; 
  color: #8A7F78; 
  margin-top: 3px; 
  font-weight: 500;
}

/* Status badge */
.oo-status {
  display: inline-flex; 
  align-items: center; 
  gap: 6px;
  padding: 5px 12px; 
  border-radius: 100px;
  font-size: 11px; 
  font-weight: 800; 
  text-transform: uppercase; 
  letter-spacing: .05em;
}
.oo-status::before { content: ''; width: 6px; height: 6px; border-radius: 50%; }
.oo-status.pending   { background: #FEF3C7; color: #D97706; }
.oo-status.pending::before   { background: #D97706; }
.oo-status.accepted  { background: #DBEAFE; color: #2563EB; }
.oo-status.accepted::before  { background: #2563EB; }
.oo-status.preparing { background: #F3E8FF; color: #7C3AED; }
.oo-status.preparing::before { background: #7C3AED; }
.oo-status.ready     { background: #CCFBF1; color: #0D9488; }
.oo-status.ready::before     { background: #0D9488; }
.oo-status.completed { background: #DCFCE7; color: var(--success-green); }
.oo-status.completed::before { background: var(--success-green); }
.oo-status.cancelled { background: #FEE2E2; color: var(--warning-red); }
.oo-status.cancelled::before { background: var(--warning-red); }

.oo-card-info { 
  display: grid; 
  grid-template-columns: 1fr 1fr; 
  gap: 12px; 
  margin-bottom: 16px; 
}
.oo-info-row  { display: flex; flex-direction: column; }
.oo-info-label{ 
  font-size: 10px; 
  color: #8A7F78; 
  font-weight: 700; 
  text-transform: uppercase; 
  letter-spacing: .04em; 
  margin-bottom: 2px;
}
.oo-info-val  { font-size: 13px; color: var(--dark-black); font-weight: 600; }
.oo-info-val.gold { color: var(--primary-green); font-weight: 700; }

.oo-items-list { 
  margin-bottom: 16px; 
  padding: 12px 14px; 
  background: rgba(138, 165, 1, 0.05); 
  border-radius: 12px; 
  border: 1px solid rgba(138, 165, 1, 0.1); 
}
.oo-item-row   { 
  font-size: 12px; 
  color: var(--text-dark); 
  padding: 4px 0; 
  display: flex; 
  justify-content: space-between; 
  font-weight: 500;
}

/* Payment badge */
.pay-badge {
  display: inline-block; 
  padding: 2px 8px; 
  border-radius: 100px;
  font-size: 10px; 
  font-weight: 800;
  text-transform: uppercase;
  margin-left: 4px;
}
.pay-badge.unpaid  { background: #FEE2E2; color: var(--warning-red); }
.pay-badge.paid    { background: #DCFCE7; color: var(--success-green); }
.pay-badge.pending { background: #FEF3C7; color: #D97706; }
.pay-badge.partial { background: #F3E8FF; color: #7C3AED; }
.pay-badge.cod     { background: #E0E7FF; color: #4338CA; }

.oo-note-block {
  margin-bottom: 14px;
  padding: 10px 12px;
  background: rgba(67, 56, 202, 0.06);
  border: 1px solid rgba(67, 56, 202, 0.12);
  border-radius: 12px;
  font-size: 12px;
  line-height: 1.5;
  color: var(--text-dark);
}
.oo-note-block strong { color: #4338CA; font-weight: 800; }

/* Action buttons */
.oo-actions { 
  display: flex; 
  gap: 8px; 
  flex-wrap: wrap; 
  margin-top: auto; 
}
.oo-btn {
  flex: 1; 
  min-width: 100px;
  padding: 10px 14px;
  border-radius: 100px;
  font-size: 12px; 
  font-weight: 700;
  cursor: pointer; 
  border: none;
  transition: all .18s;
  display: flex; 
  align-items: center; 
  justify-content: center; 
  gap: 5px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.05);
}
.oo-btn:disabled { opacity: .4; cursor: not-allowed; }
.oo-btn.accept   { background: #3B82F6; color: #fff; }
.oo-btn.prepare  { background: #8B5CF6; color: #fff; }
.oo-btn.ready    { background: #14B8A6; color: #fff; }
.oo-btn.complete { background: var(--primary-green); color: var(--text-light); }
.oo-btn.cancel   { background: #FEE2E2; color: var(--warning-red); border: 1px solid rgba(170, 51, 51, 0.2); }
.oo-btn.view     { background: #fff; color: var(--primary-green); border: 1px solid rgba(138, 165, 1, 0.25); }
.oo-btn:not(:disabled):hover { 
  filter: brightness(1.05); 
  transform: scale(1.02); 
  box-shadow: 0 6px 14px rgba(0,0,0,0.08);
}

/* Empty state */
.oo-empty { text-align: center; padding: 60px 20px; color: #8A7F78; }
.oo-empty h3 { font-size: 18px; margin-top: 12px; color: var(--text-dark); }
.oo-empty p  { font-size: 13px; margin-top: 6px; }

/* Loading spinner */
.oo-loading { text-align: center; padding: 40px; }
.spinner {
  display: inline-block; 
  width: 32px; 
  height: 32px;
  border: 3px solid rgba(138, 165, 1, 0.15);
  border-top-color: var(--primary-green);
  border-radius: 50%;
  animation: spin 0.7s linear infinite;
}
@keyframes spin { to { transform: rotate(360deg); } }

/* Toast */
.oo-toast {
  position: fixed; 
  top: 85px; 
  right: 24px; 
  z-index: 9999;
  background: var(--dark-black); 
  border: 1px solid var(--primary-green);
  color: var(--text-light); 
  border-radius: 12px;
  padding: 14px 22px; 
  font-size: 13px; 
  font-weight: 600;
  box-shadow: 0 12px 30px rgba(0,0,0,0.15);
  display: none; 
  max-width: 340px;
  animation: slideIn .3s ease;
}
.oo-toast.show { display: block; }
@keyframes slideIn { from { transform: translateX(100%); opacity: 0; } to { transform: translateX(0); opacity: 1; } }

/* Cancel Modal */
.oo-modal-overlay {
  display: none; 
  position: fixed; 
  inset: 0;
  background: rgba(0,0,0,0.45); 
  backdrop-filter: blur(4px);
  z-index: 9999;
  align-items: center; 
  justify-content: center;
  animation: fadeIn 0.2s ease;
}
.oo-modal-overlay.show { display: flex; }
.oo-modal {
  background: #fff; 
  border: 1px solid rgba(138, 165, 1, 0.2);
  border-radius: 22px; 
  padding: 32px; 
  max-width: 420px; 
  width: 90%;
  text-align: center;
  box-shadow: 0 20px 48px rgba(0,0,0,0.12);
  color: var(--text-dark);
  animation: modalPop 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
}
.oo-modal h3   { font-size: 20px; font-weight: 800; color: var(--text-dark); margin-bottom: 10px; }
.oo-modal p    { color: #8A7F78; font-size: 14px; margin-bottom: 12px; }
.oo-modal input{
  width: 100%; 
  padding: 12px 16px; 
  border-radius: 12px;
  background: #F8F9F4; 
  border: 1px solid rgba(138, 165, 1, 0.3);
  color: var(--dark-black); 
  font-size: 14px; 
  margin-bottom: 20px; 
  outline: none;
  box-sizing: border-box;
}
.oo-modal input:focus { 
  border-color: var(--primary-green); 
  background: #fff;
}
.oo-modal-actions { display: flex; gap: 12px; }
.oo-modal-actions button { flex: 1; }

@keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
@keyframes modalPop { from { transform: scale(0.9) translateY(10px); opacity: 0; } to { transform: scale(1) translateY(0); opacity: 1; } }
</style>

<main class="main-content">
  <div class="oo-wrap">

    <!-- Header Row (Dashboard styled) -->
    <div class="dashboard-header">
      <div>
        <span class="eyebrow">Online Orders</span>
        <h1>Order Management Overview</h1>
      </div>
      <div style="display:flex;align-items:center;gap:12px;">
        <button id="refreshBtn" onclick="loadOrders()" class="date-pill" style="cursor:pointer; border:none; outline:none; display:flex; align-items:center; gap:6px;">
          🔄 Refresh
        </button>
        <button class="date-pill" id="bellBtn" onclick="toggleNotifPanel()" style="cursor:pointer; border:none; outline:none; position:relative; display:flex; align-items:center; gap:6px;">
          🔔 Notifications
          <span class="oo-badge" id="notifBadge">0</span>
        </button>
      </div>
    </div>

    <!-- Summary Cards (Stat Cards styled) -->
    <div class="oo-summary" id="summaryCards">
      <div class="stat-card s-pending">
        <div class="stat-icon">🟡</div>
        <div>
          <p>New Orders</p>
          <h2 id="sum-pending">—</h2>
        </div>
      </div>
      <div class="stat-card s-accepted">
        <div class="stat-icon">🔵</div>
        <div>
          <p>Accepted</p>
          <h2 id="sum-accepted">—</h2>
        </div>
      </div>
      <div class="stat-card s-preparing">
        <div class="stat-icon">👨‍🍳</div>
        <div>
          <p>Preparing</p>
          <h2 id="sum-preparing">—</h2>
        </div>
      </div>
      <div class="stat-card s-ready">
        <div class="stat-icon">✅</div>
        <div>
          <p>Ready</p>
          <h2 id="sum-ready">—</h2>
        </div>
      </div>
      <div class="stat-card s-completed">
        <div class="stat-icon">🏆</div>
        <div>
          <p>Completed Today</p>
          <h2 id="sum-completed">—</h2>
        </div>
      </div>
      <div class="stat-card s-sales">
        <div class="stat-icon">💰</div>
        <div>
          <p>Today's Sales</p>
          <h2 id="sum-sales" style="font-size:22px;">—</h2>
        </div>
      </div>
    </div>

    <!-- Status Tabs -->
    <div class="oo-tabs" id="statusTabs">
      <button class="oo-tab active" data-s="all"       onclick="switchTab(this)">All<span class="tab-count" id="tc-all">0</span></button>
      <button class="oo-tab"        data-s="pending"   onclick="switchTab(this)">Pending<span class="tab-count" id="tc-pending">0</span></button>
      <button class="oo-tab"        data-s="accepted"  onclick="switchTab(this)">Accepted<span class="tab-count" id="tc-accepted">0</span></button>
      <button class="oo-tab"        data-s="preparing" onclick="switchTab(this)">Preparing<span class="tab-count" id="tc-preparing">0</span></button>
      <button class="oo-tab"        data-s="ready"     onclick="switchTab(this)">Ready<span class="tab-count" id="tc-ready">0</span></button>
      <button class="oo-tab"        data-s="completed" onclick="switchTab(this)">Completed<span class="tab-count" id="tc-completed">0</span></button>
      <button class="oo-tab"        data-s="cancelled" onclick="switchTab(this)">Cancelled<span class="tab-count" id="tc-cancelled">0</span></button>
    </div>

    <!-- Orders Grid -->
    <div id="ordersGrid" class="oo-grid">
      <div class="oo-loading"><div class="spinner"></div></div>
    </div>

  </div><!-- /.oo-wrap -->
</main>

<!-- Toast -->
<div class="oo-toast" id="ooToast"></div>

<!-- Cancel Modal -->
<div class="oo-modal-overlay" id="cancelModal">
  <div class="oo-modal">
    <div style="font-size:40px;margin-bottom:8px;">⚠️</div>
    <h3>Cancel Order</h3>
    <p id="cancelModalOrderNo" style="font-weight:700;color:var(--c-pending);font-size:16px;margin-bottom:12px;"></p>
    <p>Please provide a reason for cancellation:</p>
    <input type="text" id="cancelNote" placeholder="Enter reason (optional)" />
    <div class="oo-modal-actions">
      <button class="oo-btn view" onclick="closeCancelModal()">Never mind</button>
      <button class="oo-btn cancel" id="confirmCancelBtn">Yes, Cancel Order</button>
    </div>
  </div>
</div>

<script>
// ─── State ───────────────────────────────────────────────────────────────────
let allOrders        = [];
let currentTab       = 'all';
let prevUnreadCount  = 0;
let cancelTargetId   = null;
let cancelTargetNo   = null;
let isUpdating       = {};

// ─── Boot ─────────────────────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  loadSummary();
  loadOrders();
  // Poll every 10 seconds
  setInterval(() => {
    loadSummary();
    loadOrders(true); // silent refresh
  }, 10000);
});

// ─── API helpers ──────────────────────────────────────────────────────────────
async function apiFetch(url, opts = {}) {
  const res = await fetch(url, {
    credentials: 'same-origin',
    headers: { 'Accept': 'application/json', 'Content-Type': 'application/json' },
    ...opts,
  });

  let data = null;
  try { data = await res.json(); } catch (e) { /* non-JSON body */ }

  if (!res.ok) {
    const msg = data?.messages?.error
      ?? data?.message
      ?? (typeof data?.messages === 'string' ? data.messages : null)
      ?? `Request failed (${res.status})`;
    throw new Error(msg);
  }

  return data;
}

// ─── Load Summary Cards ───────────────────────────────────────────────────────
async function loadSummary() {
  try {
    const r = await apiFetch('/api/admin/dashboard/order-summary');
    const d = r.data;
    document.getElementById('sum-pending').textContent   = d.pending;
    document.getElementById('sum-accepted').textContent  = d.accepted;
    document.getElementById('sum-preparing').textContent = d.preparing;
    document.getElementById('sum-ready').textContent     = d.ready;
    document.getElementById('sum-completed').textContent = d.completed_today;
    document.getElementById('sum-sales').textContent     = '৳ ' + parseFloat(d.today_sales).toLocaleString('en-IN', {minimumFractionDigits:0});

    // Notification badge
    const badge = document.getElementById('notifBadge');
    if (d.unread_count > 0) {
      badge.textContent = d.unread_count;
      badge.classList.add('show');
      // If new unread notifications appeared since last poll → alert!
      if (d.unread_count > prevUnreadCount && prevUnreadCount !== 0) {
        playNotifSound();
        showToast('🔔 New online order received!', 6000);
      }
      prevUnreadCount = d.unread_count;
    } else {
      badge.classList.remove('show');
      prevUnreadCount = 0;
    }
  } catch(e) { /* silent */ }
}

// ─── Load & Render Orders ─────────────────────────────────────────────────────
async function loadOrders(silent = false) {
  if (!silent) {
    document.getElementById('ordersGrid').innerHTML = '<div class="oo-loading"><div class="spinner"></div></div>';
  }
  try {
    const r = await apiFetch('/api/admin/online-orders');
    allOrders = r.data || [];
    updateTabCounts();
    renderOrders();
  } catch(e) {
    document.getElementById('ordersGrid').innerHTML = '<div class="oo-empty"><div style="font-size:48px;">⚠️</div><h3>Could not load orders</h3><p>Check your connection</p></div>';
  }
}

function updateTabCounts() {
  const counts = {};
  allOrders.forEach(o => { counts[o.status] = (counts[o.status] || 0) + 1; });
  const tabs = ['all','pending','accepted','preparing','ready','completed','cancelled'];
  tabs.forEach(t => {
    const el = document.getElementById('tc-' + t);
    if (el) el.textContent = t === 'all' ? allOrders.length : (counts[t] || 0);
  });
}

function switchTab(btn) {
  document.querySelectorAll('.oo-tab').forEach(t => t.classList.remove('active'));
  btn.classList.add('active');
  currentTab = btn.dataset.s;
  renderOrders();
}

function renderOrders() {
  const grid = document.getElementById('ordersGrid');
  const list = currentTab === 'all' ? allOrders : allOrders.filter(o => o.status === currentTab);

  if (list.length === 0) {
    grid.innerHTML = `<div class="oo-empty" style="grid-column:1/-1">
      <div style="font-size:56px;">📭</div>
      <h3>No ${currentTab === 'all' ? '' : currentTab} orders</h3>
      <p>Orders will appear here as they arrive</p>
    </div>`;
    return;
  }

  grid.innerHTML = list.map(o => orderCard(o)).join('');
}

// ─── Order Card ───────────────────────────────────────────────────────────────
function orderCard(o) {
  const orderedAt = formatOrderTime(o.created_at);
  const isPending = o.status === 'pending';
  const payment   = formatPaymentDisplay(o);
  const delivery  = parseOrderNote(o.note);

  const itemsHTML = o.item_count
    ? `<div class="oo-items-list"><div class="oo-item-row"><span>${o.item_count} item(s)</span><span class="gold">৳ ${parseFloat(o.grand_total).toFixed(2)}</span></div></div>`
    : '';

  const noteHTML = (delivery.time || delivery.note)
    ? `<div class="oo-note-block">
        ${delivery.time ? `<div><strong>Delivery time:</strong> ${esc(delivery.time)}</div>` : ''}
        ${delivery.note  ? `<div><strong>Delivery note:</strong> ${esc(delivery.note)}</div>` : ''}
       </div>`
    : (o.note ? `<div class="oo-note-block"><strong>Note:</strong> ${esc(o.note)}</div>` : '');

  return `
  <div class="oo-card ${isPending ? 'is-pending' : ''}" id="card-${o.id}">
    <div class="oo-card-head">
      <div>
        <div class="oo-order-no">${esc(o.order_no)}</div>
        <div class="oo-time">🕐 ${orderedAt}</div>
      </div>
      <span class="oo-status ${o.status}">${statusLabel(o.status)}</span>
    </div>

    <div class="oo-card-info">
      <div class="oo-info-row">
        <span class="oo-info-label">Customer</span>
        <span class="oo-info-val">${esc(o.customer_name || 'Guest')}</span>
      </div>
      <div class="oo-info-row">
        <span class="oo-info-label">Phone</span>
        <span class="oo-info-val">${esc(o.phone || '—')}</span>
      </div>
      <div class="oo-info-row" style="grid-column: 1 / -1;">
        <span class="oo-info-label">Address</span>
        <span class="oo-info-val">${esc(o.address || '—')}</span>
      </div>
      <div class="oo-info-row">
        <span class="oo-info-label">Subtotal / Discount</span>
        <span class="oo-info-val">৳ ${parseFloat(o.subtotal || 0).toFixed(2)}${parseFloat(o.discount) > 0 ? ` <span style="color:#16a34a">(-৳${parseFloat(o.discount).toFixed(2)}${o.coupon_code ? ' · ' + esc(o.coupon_code) : ''})</span>` : ''}</span>
      </div>
      <div class="oo-info-row">
        <span class="oo-info-label">Grand Total</span>
        <span class="oo-info-val gold">৳ ${parseFloat(o.grand_total).toFixed(2)}</span>
      </div>
      <div class="oo-info-row">
        <span class="oo-info-label">Payment</span>
        <span class="oo-info-val">${esc(o.payment_method_name || '—')} <span class="pay-badge ${payment.cls}">${payment.label}</span></span>
      </div>
    </div>

    ${noteHTML}
    ${itemsHTML}

    <div class="oo-actions">
      ${actionButtons(o)}
    </div>
  </div>`;
}

function actionButtons(o) {
  const id = o.id ?? o.order_id ?? o.orderNo;
  const no = esc(o.order_no);
  switch (o.status) {
    case 'pending':
      return `
        <button class="oo-btn accept"  onclick="updateStatus(${id},'accepted')" id="btn-accept-${id}">✅ Accept</button>
        <button class="oo-btn cancel"  onclick="openCancelModal(${id},'${no}')" id="btn-cancel-${id}">✖ Cancel</button>`;
    case 'accepted':
      return `
        <button class="oo-btn prepare" onclick="updateStatus(${id},'preparing')" id="btn-prepare-${id}">👨‍🍳 Start Preparing</button>
        <button class="oo-btn cancel"  onclick="openCancelModal(${id},'${no}')"  id="btn-cancel-${id}">✖ Cancel</button>`;
    case 'preparing':
      return `<button class="oo-btn ready" onclick="updateStatus(${id},'ready')" id="btn-ready-${id}">🔔 Mark as Ready</button>`;
    case 'ready':
      return `<button class="oo-btn complete" onclick="updateStatus(${id},'completed')" id="btn-complete-${id}">🏁 Complete Order</button>`;
    case 'completed':
      return `<button class="oo-btn view" onclick="window.open('/admin/orders/receipt/${id}','_blank')">🧾 Print Receipt</button>`;
    case 'cancelled':
      return `<button class="oo-btn view" onclick="window.open('/admin/orders/show/${id}','_blank')">👁 View</button>`;
    default:
      return '';
  }
}

// ─── Status Update ────────────────────────────────────────────────────────────
async function updateStatus(orderId, newStatus, note = '') {
  if (isUpdating[orderId]) return;
  isUpdating[orderId] = true;

  // Disable all buttons on that card
  const card = document.getElementById('card-' + orderId);
  if (card) card.querySelectorAll('button').forEach(b => { b.disabled = true; b.textContent = '⏳ …'; });

  try {
    await apiFetch(`/api/admin/online-orders/${orderId}/status`, {
      method: 'PUT',
      body: JSON.stringify({ status: newStatus, note }),
    });
    showToast(`✅ Order updated to "${statusLabel(newStatus)}"`, 3500);
    await loadOrders(true);
    await loadSummary();
  } catch(e) {
    showToast('❌ ' + (e.message || 'Failed to update status. Please try again.'), 5000);
    await loadOrders(true);
  } finally {
    isUpdating[orderId] = false;
  }
}

// ─── Cancel Modal ─────────────────────────────────────────────────────────────
function openCancelModal(orderId, orderNo) {
  // capture ID locally to avoid null issues
  const targetId = orderId;
  cancelTargetId = targetId;
  cancelTargetNo = orderNo;

  document.getElementById('cancelModalOrderNo').textContent = orderNo;
  document.getElementById('cancelNote').value = '';

  const btn = document.getElementById('confirmCancelBtn');
  btn.onclick = () => {
    const note = document.getElementById('cancelNote').value;
    closeCancelModal();
    if (targetId) {
      updateStatus(targetId, 'cancelled', note);
    } else {
      showToast('❌ Unable to cancel order: Invalid ID', 5000);
    }
  };

  document.getElementById('cancelModal').classList.add('show');
}
function closeCancelModal() {
  document.getElementById('cancelModal').classList.remove('show');
  cancelTargetId = null;
}

// ─── Notification panel toggle (simple) ───────────────────────────────────────
function toggleNotifPanel() {
  // Mark all as read
  apiFetch('/api/admin/notifications/all/read', { method: 'PUT' }).then(() => {
    document.getElementById('notifBadge').classList.remove('show');
    prevUnreadCount = 0;
  });
  // Navigate to orders list with pending filter
  switchTab(document.querySelector('.oo-tab[data-s="pending"]'));
}

// ─── Toast ────────────────────────────────────────────────────────────────────
let toastTimer;
function showToast(msg, duration = 4000) {
  const t = document.getElementById('ooToast');
  t.textContent = msg;
  t.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => t.classList.remove('show'), duration);
}

// ─── Notification Sound (Web Audio API) ───────────────────────────────────────
function playNotifSound() {
  try {
    const ctx = new (window.AudioContext || window.webkitAudioContext)();
    [0, 0.15, 0.3].forEach((delay, i) => {
      const osc  = ctx.createOscillator();
      const gain = ctx.createGain();
      osc.connect(gain); gain.connect(ctx.destination);
      osc.frequency.value = 880 + i * 220;
      gain.gain.setValueAtTime(0.3, ctx.currentTime + delay);
      gain.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + delay + 0.4);
      osc.start(ctx.currentTime + delay);
      osc.stop(ctx.currentTime + delay + 0.4);
    });
  } catch(e) { /* AudioContext not available */ }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────
function statusLabel(s) {
  const labels = {
    pending:'Pending', accepted:'Accepted', preparing:'Preparing',
    ready:'Ready', completed:'Completed', cancelled:'Cancelled',
    served:'Served', paid:'Paid',
  };
  return labels[s] || s;
}

function esc(str) {
  if (!str) return '';
  return String(str).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}

function parseMysqlDate(dateStr) {
  if (!dateStr) return null;
  const [datePart, timePart = '00:00:00'] = String(dateStr).trim().split(' ');
  const [y, m, d] = datePart.split('-').map(Number);
  const [hh, mm, ss] = timePart.split(':').map(Number);
  if (!y || !m || !d) return null;
  return new Date(y, m - 1, d, hh || 0, mm || 0, ss || 0);
}

function formatOrderTime(dateStr) {
  const d = parseMysqlDate(dateStr);
  if (!d || isNaN(d.getTime())) return '—';
  return d.toLocaleString('en-BD', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    hour12: true,
  });
}

function parseOrderNote(note) {
  const result = { time: '', note: '' };
  if (!note) return result;
  String(note).split('\n').forEach((line) => {
    const trimmed = line.trim();
    if (trimmed.toLowerCase().startsWith('delivery time:')) {
      result.time = trimmed.replace(/^delivery time:\s*/i, '');
    } else if (trimmed.toLowerCase().startsWith('delivery note:')) {
      result.note = trimmed.replace(/^delivery note:\s*/i, '');
    } else if (!result.note) {
      result.note = trimmed;
    }
  });
  return result;
}

function formatPaymentDisplay(o) {
  const method = String(o.payment_method_name || '').toUpperCase();
  const status = String(o.payment_status || 'unpaid').toLowerCase();

  if (method === 'CASH') {
    if (status === 'paid') {
      return { label: 'Cash Received', cls: 'paid' };
    }
    return { label: 'Cash on Delivery', cls: 'cod' };
  }

  if (method === 'SSLZ') {
    if (status === 'paid') {
      return { label: 'Paid Online', cls: 'paid' };
    }
    return { label: 'Awaiting Payment', cls: 'pending' };
  }

  if (status === 'paid') {
    return { label: 'Paid', cls: 'paid' };
  }

  return { label: 'Awaiting Payment', cls: 'pending' };
}
</script>
