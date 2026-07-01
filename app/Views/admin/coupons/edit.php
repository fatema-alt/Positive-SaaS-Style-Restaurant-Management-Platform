<?= view('layouts/header') ?>
<?= view('layouts/sidebar') ?>

<main class="main-content">
    <div class="page-header">
        <div>
            <span class="eyebrow">Marketing</span>
            <h1>Edit Coupon</h1>
        </div>

        <a href="<?= base_url('admin/coupons') ?>" class="btn-light">Back</a>
    </div>

    <div class="form-card">
        <form method="post" action="<?= base_url('admin/coupons/update/' . $coupon['id']) ?>">
            <div class="form-grid">
                <div class="form-group">
                    <label>Coupon Code *</label>
                    <input type="text" name="code" required
                           value="<?= esc(old('code', $coupon['code'])) ?>" style="text-transform:uppercase;">
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <input type="text" name="description"
                           value="<?= esc(old('description', $coupon['description'])) ?>">
                </div>

                <div class="form-group">
                    <label>Discount Type *</label>
                    <select name="type" id="couponType" required>
                        <option value="fixed" <?= old('type', $coupon['type']) === 'fixed' ? 'selected' : '' ?>>Fixed amount (৳)</option>
                        <option value="percent" <?= old('type', $coupon['type']) === 'percent' ? 'selected' : '' ?>>Percentage (%)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Discount Value *</label>
                    <input type="number" name="value" step="0.01" min="0.01" required
                           value="<?= esc(old('value', $coupon['value'])) ?>">
                </div>

                <div class="form-group">
                    <label>Minimum Order (৳)</label>
                    <input type="number" name="min_order" step="0.01" min="0"
                           value="<?= esc(old('min_order', $coupon['min_order'])) ?>">
                </div>

                <div class="form-group" id="maxDiscountGroup">
                    <label>Max Discount (৳) <small>for percentage coupons</small></label>
                    <input type="number" name="max_discount" step="0.01" min="0"
                           value="<?= esc(old('max_discount', $coupon['max_discount'])) ?>">
                </div>

                <div class="form-group">
                    <label>Usage Limit <small>(leave blank for unlimited)</small></label>
                    <input type="number" name="usage_limit" min="1"
                           value="<?= esc(old('usage_limit', $coupon['usage_limit'])) ?>">
                </div>

                <div class="form-group">
                    <label>Times Used</label>
                    <input type="text" value="<?= (int) ($coupon['used_count'] ?? 0) ?>" disabled>
                </div>

                <div class="form-group">
                    <label>Starts At</label>
                    <input type="datetime-local" name="starts_at"
                           value="<?= esc(old('starts_at', !empty($coupon['starts_at']) ? date('Y-m-d\TH:i', strtotime($coupon['starts_at'])) : '')) ?>">
                </div>

                <div class="form-group">
                    <label>Expires At</label>
                    <input type="datetime-local" name="expires_at"
                           value="<?= esc(old('expires_at', !empty($coupon['expires_at']) ? date('Y-m-d\TH:i', strtotime($coupon['expires_at'])) : '')) ?>">
                </div>

                <div class="form-group">
                    <label>Status</label>
                    <select name="status">
                        <option value="active" <?= old('status', $coupon['status']) === 'active' ? 'selected' : '' ?>>Active</option>
                        <option value="inactive" <?= old('status', $coupon['status']) === 'inactive' ? 'selected' : '' ?>>Inactive</option>
                    </select>
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-save">Update Coupon</button>
            </div>
        </form>
    </div>
</main>

<script>
document.getElementById('couponType').addEventListener('change', function () {
    document.getElementById('maxDiscountGroup').style.display =
        this.value === 'percent' ? '' : 'none';
});
document.getElementById('couponType').dispatchEvent(new Event('change'));
</script>
