<?= view('layouts/header') ?>
<?= view('layouts/sidebar') ?>

<main class="main-content">
    <div class="page-header">
        <div>
            <span class="eyebrow">Marketing</span>
            <h1>Add Coupon</h1>
        </div>

        <a href="<?= base_url('admin/coupons') ?>" class="btn-light">Back</a>
    </div>

    <div class="form-card">
        <form method="post" action="<?= base_url('admin/coupons/store') ?>">
            <div class="form-grid">
                <div class="form-group">
                    <label>Coupon Code *</label>
                    <input type="text" name="code" placeholder="e.g. KOFI10" required
                           value="<?= esc(old('code')) ?>" style="text-transform:uppercase;">
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <input type="text" name="description" placeholder="Short label shown to customers"
                           value="<?= esc(old('description')) ?>">
                </div>

                <div class="form-group">
                    <label>Discount Type *</label>
                    <select name="type" id="couponType" required>
                        <option value="fixed" <?= old('type', 'fixed') === 'fixed' ? 'selected' : '' ?>>Fixed amount (৳)</option>
                        <option value="percent" <?= old('type') === 'percent' ? 'selected' : '' ?>>Percentage (%)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Discount Value *</label>
                    <input type="number" name="value" step="0.01" min="0.01" required
                           value="<?= esc(old('value', '10')) ?>">
                </div>

                <div class="form-group">
                    <label>Minimum Order (৳)</label>
                    <input type="number" name="min_order" step="0.01" min="0"
                           value="<?= esc(old('min_order', '0')) ?>">
                </div>

                <div class="form-group" id="maxDiscountGroup">
                    <label>Max Discount (৳) <small>for percentage coupons</small></label>
                    <input type="number" name="max_discount" step="0.01" min="0"
                           value="<?= esc(old('max_discount')) ?>">
                </div>

                <div class="form-group">
                    <label>Usage Limit <small>(leave blank for unlimited)</small></label>
                    <input type="number" name="usage_limit" min="1"
                           value="<?= esc(old('usage_limit')) ?>">
                </div>

                <div class="form-group">
                    <label>Starts At</label>
                    <input type="datetime-local" name="starts_at" value="<?= esc(old('starts_at')) ?>">
                </div>

                <div class="form-group">
                    <label>Expires At</label>
                    <input type="datetime-local" name="expires_at" value="<?= esc(old('expires_at')) ?>">
                </div>

                <div class="form-group">
                    <label>Status</label>
                    <select name="status">
                        <option value="active" <?= old('status', 'active') === 'active' ? 'selected' : '' ?>>Active</option>
                        <option value="inactive" <?= old('status') === 'inactive' ? 'selected' : '' ?>>Inactive</option>
                    </select>
                </div>
            </div>

            <button type="submit" class="btn-primary">Save Coupon</button>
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
