<?= view('layouts/header') ?>
<?= view('layouts/sidebar') ?>

<?php
$lowStockCount = !empty($lowStockItems) ? count($lowStockItems) : 0;
$recentOrderCount = !empty($recentOrders) ? count($recentOrders) : 0;
$topItemCount = !empty($topItems) ? count($topItems) : 0;
?>

<main class="main-content modern-dashboard">

    <section class="dash-hero">
        <div>
            <span class="eyebrow">Restaurant Control Center</span>
            <h1>Dashboard Overview</h1>
            <p>Monitor sales, orders, inventory and business performance from one place.</p>
        </div>

        <div class="hero-date-card">
            <span>Today</span>
            <strong><?= date('d M, Y') ?></strong>
        </div>
    </section>

    <section class="modern-stats-grid">

        <div class="modern-stat-card sales">
            <div class="stat-top">
                <span class="modern-stat-icon">💰</span>
                <span class="stat-label">Today Sales</span>
            </div>
            <h2><?= number_format($todaySales, 2) ?></h2>
            <p>BDT revenue collected today</p>
        </div>

        <div class="modern-stat-card orders">
            <div class="stat-top">
                <span class="modern-stat-icon">🧾</span>
                <span class="stat-label">Today Orders</span>
            </div>
            <h2><?= $todayOrders ?></h2>
            <p>Total completed and active orders</p>
        </div>

        <div class="modern-stat-card stock">
            <div class="stat-top">
                <span class="modern-stat-icon">⚠️</span>
                <span class="stat-label">Low Stock</span>
            </div>
            <h2><?= $lowStockCount ?></h2>
            <p>Items need inventory attention</p>
        </div>

        <div class="modern-stat-card popular">
            <div class="stat-top">
                <span class="modern-stat-icon">🔥</span>
                <span class="stat-label">Top Items</span>
            </div>
            <h2><?= $topItemCount ?></h2>
            <p>Popular items from sales data</p>
        </div>

    </section>

    <section class="dashboard-layout">

        <div class="modern-panel recent-orders-panel">
            <div class="modern-panel-header">
                <div>
                    <h3>Recent Orders</h3>
                    <p>Latest customer orders</p>
                </div>
                <span>Latest <?= $recentOrderCount ?></span>
            </div>

            <div class="modern-list">
                <?php if (!empty($recentOrders)): ?>
                    <?php foreach ($recentOrders as $order): ?>
                        <div class="modern-list-row">
                            <div class="row-left">
                                <span class="row-icon">🛍️</span>
                                <div>
                                    <strong><?= esc($order['order_no']) ?></strong>
                                    <small><?= esc($order['order_type']) ?></small>
                                </div>
                            </div>

                            <div class="row-price">
                                <?= number_format($order['grand_total'], 2) ?>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php else: ?>
                    <div class="empty-modern-state">
                        <span>🧾</span>
                        <p>No orders found today.</p>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="modern-panel top-items-panel">
            <div class="modern-panel-header">
                <div>
                    <h3>Top Selling Items</h3>
                    <p>Most demanded menu items</p>
                </div>
                <span>Popular</span>
            </div>

            <div class="modern-list">
                <?php if (!empty($topItems)): ?>
                    <?php foreach ($topItems as $index => $item): ?>
                        <div class="modern-list-row">
                            <div class="row-left">
                                <span class="rank-badge"><?= $index + 1 ?></span>
                                <div>
                                    <strong><?= esc($item['name']) ?></strong>
                                    <small>Customer favorite</small>
                                </div>
                            </div>

                            <div class="row-price">
                                <?= $item['total_sold'] ?> sold
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php else: ?>
                    <div class="empty-modern-state">
                        <span>🍽️</span>
                        <p>No sales data found.</p>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="modern-panel low-stock-panel">
            <div class="modern-panel-header">
                <div>
                    <h3>Low Stock Alerts</h3>
                    <p>Inventory items below safe level</p>
                </div>
                <span class="danger-pill">Alert</span>
            </div>

            <div class="modern-list compact">
                <?php if (!empty($lowStockItems)): ?>
                    <?php foreach ($lowStockItems as $stock): ?>
                        <div class="modern-list-row danger-row">
                            <div class="row-left">
                                <span class="row-icon danger-icon">!</span>
                                <div>
                                    <strong><?= esc($stock['name']) ?></strong>
                                    <small>Restock required</small>
                                </div>
                            </div>

                            <div class="row-price danger-text">
                                <?= $stock['current_stock'] ?>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php else: ?>
                    <div class="empty-modern-state">
                        <span>✅</span>
                        <p>No low stock items.</p>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="modern-panel payment-panel">
            <div class="modern-panel-header">
                <div>
                    <h3>Payment Summary</h3>
                    <p>Today’s payment breakdown</p>
                </div>
                <span>Today</span>
            </div>

            <?php if (!empty($paymentSummary)): ?>
                <?php foreach ($paymentSummary as $payment): ?>
                    <?php $percent = min(100, ($payment['total'] / max($todaySales, 1)) * 100); ?>
                    <div class="modern-payment-row">
                        <div>
                            <strong><?= esc($payment['name']) ?></strong>
                            <span><?= number_format($payment['total'], 2) ?> BDT</span>
                        </div>
                        <div class="modern-payment-bar">
                            <div style="width: <?= $percent ?>%"></div>
                        </div>
                    </div>
                <?php endforeach; ?>
            <?php else: ?>
                <div class="empty-modern-state">
                    <span>💳</span>
                    <p>No payments today.</p>
                </div>
            <?php endif; ?>
        </div>

       <div class="modern-panel ai-tip-panel">
    <div class="modern-panel-header">
        <div>
            <h3>AI Business Tip</h3>
            <p>Quick smart suggestion</p>
        </div>
        <span>AI</span>
    </div>

    <?php
        $tipIcon = '🤖';
        $tipTitle = 'Use Ask AI for deeper analysis';
        $tipText = 'Ask about today’s sales, top items, low stock priority, or profit improvement suggestions.';

        if (!empty($lowStockItems)) {
            $firstLowStock = $lowStockItems[0];

            $tipIcon = '⚠️';
            $tipTitle = 'Restock priority needed';
            $tipText = esc($firstLowStock['name']) . ' stock is low. Restock this item first to avoid order problems.';
        } elseif (!empty($topItems)) {
            $topItem = $topItems[0];

            $tipIcon = '🔥';
            $tipTitle = 'Promotion opportunity';
            $tipText = esc($topItem['name']) . ' is performing well. Create a combo or special offer around this item.';
        } elseif ((int) $todayOrders === 0) {
            $tipIcon = '📉';
            $tipTitle = 'No orders yet today';
            $tipText = 'No orders recorded today. Check POS activity or run a quick discount offer to attract customers.';
        } elseif ((float) $todaySales > 0) {
            $tipIcon = '📈';
            $tipTitle = 'Business is active today';
            $tipText = 'Sales activity is running today. Ask AI to analyze profit, top items, and stock risk for better decisions.';
        }
    ?>

    <div class="ai-tip-card">
        <span><?= $tipIcon ?></span>
        <div>
            <strong><?= $tipTitle ?></strong>
            <p><?= $tipText ?></p>
        </div>
    </div>
</div>
        </div>

    </section>

</main>