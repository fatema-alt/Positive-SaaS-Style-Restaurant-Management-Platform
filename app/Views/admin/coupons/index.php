<?= view('layouts/header') ?>
<?= view('layouts/sidebar') ?>

<main class="main-content">
    <div class="page-header">
        <div>
            <span class="eyebrow">Marketing</span>
            <h1>Promo Coupons</h1>
        </div>

        <a href="<?= base_url('admin/coupons/create') ?>" class="btn-add">+ Add Coupon</a>
    </div>

    <div id="toast" class="toast">
        <span>Action completed</span>
    </div>

    <div class="table-card">
        <table class="data-table">
            <thead>
                <tr>
                    <th>Code</th>
                    <th>Description</th>
                    <th>Discount</th>
                    <th>Min Order</th>
                    <th>Usage</th>
                    <th>Valid Until</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                <?php if (!empty($coupons)): ?>
                    <?php foreach ($coupons as $coupon): ?>
                        <?php
                        $discountLabel = $coupon['type'] === 'percent'
                            ? rtrim(rtrim(number_format((float) $coupon['value'], 2), '0'), '.') . '%'
                            : '৳' . number_format((float) $coupon['value'], 2);

                        if ($coupon['type'] === 'percent' && !empty($coupon['max_discount'])) {
                            $discountLabel .= ' (max ৳' . number_format((float) $coupon['max_discount'], 2) . ')';
                        }

                        $usageLabel = (int) ($coupon['used_count'] ?? 0);
                        if (!empty($coupon['usage_limit'])) {
                            $usageLabel .= ' / ' . (int) $coupon['usage_limit'];
                        } else {
                            $usageLabel .= ' / ∞';
                        }
                        ?>
                        <tr>
                            <td><strong><?= esc($coupon['code']) ?></strong></td>
                            <td><?= esc($coupon['description'] ?: '—') ?></td>
                            <td><?= esc($discountLabel) ?></td>
                            <td>৳ <?= number_format((float) $coupon['min_order'], 2) ?></td>
                            <td><?= esc($usageLabel) ?></td>
                            <td>
                                <?php if (!empty($coupon['expires_at'])): ?>
                                    <?= esc(date('d M Y, h:i A', strtotime($coupon['expires_at']))) ?>
                                <?php else: ?>
                                    No expiry
                                <?php endif; ?>
                            </td>
                            <td>
                                <span class="status-badge <?= esc($coupon['status']) ?>">
                                    <?= esc(ucfirst($coupon['status'])) ?>
                                </span>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="<?= base_url('admin/coupons/edit/' . $coupon['id']) ?>" class="btn-edit">
                                        ✏️ Edit
                                    </a>
                                    <a href="<?= base_url('admin/coupons/delete/' . $coupon['id']) ?>"
                                       class="btn-delete"
                                       onclick="return confirm('Delete coupon <?= esc($coupon['code']) ?>?')">
                                        🗑 Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="8">No coupons found. Create one to offer discounts on online orders.</td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</main>

<script src="<?= base_url('assets/js/toast.js') ?>"></script>
<script src="<?= base_url('assets/js/delete-confirm.js') ?>"></script>

<?php if (session()->getFlashdata('success')): ?>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        showToast("<?= esc(session()->getFlashdata('success')) ?>");
    });
</script>
<?php endif; ?>

<?php if (session()->getFlashdata('error')): ?>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        showToast("<?= esc(session()->getFlashdata('error')) ?>");
    });
</script>
<?php endif; ?>
