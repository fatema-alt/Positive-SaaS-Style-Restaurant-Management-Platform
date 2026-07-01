<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Positive POS Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="icon" type="image/png" href="<?= base_url('assets/images/pos.png') ?>">
    <link rel="stylesheet" href="<?= base_url('assets/css/style.css') ?>">
</head>

<body class="login-body">
    <div class="login-wrapper">
        <div class="login-card">
            <div class="login-brand">
                
                <img src="<?= base_url('assets/images/poslogo.png') ?>" alt="Positive POS">
                <p>Restaurant Billing, Inventory & Sales Management System</p>
            </div>

            <?php if (session()->getFlashdata('error')): ?>
                <div class="alert-error">
                    <?= esc(session()->getFlashdata('error')) ?>
                </div>
            <?php endif; ?>

            <form method="post" action="<?= base_url('login') ?>">
                <div class="form-group">
                    <label>Email</label>
                    <input id="email" type="email" name="email" placeholder="Enter email" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input id="password" type="password" name="password" placeholder="Enter password" required>
                </div>

                <button type="submit" class="login-btn">Login</button>
            </form>

            <div class="demo-login-box">
                <p class="demo-title">Try Demo Before Purchase</p>

                <button type="button" class="demo-btn owner" onclick="demoLogin('owner')">
                    Demo Owner Login
                </button>

                <button type="button" class="demo-btn salesman" onclick="demoLogin('salesman')">
                    Demo Salesman Login
                </button>
            </div>
        </div>
    </div>

    <script>
        function demoLogin(type) {
            const email = document.getElementById('email');
            const password = document.getElementById('password');

            if (type === 'owner') {
                email.value = 'owner@positivepos.com';
                password.value = '123456';
            }

            if (type === 'salesman') {
                email.value = 'salesman@positivepos.com';
                password.value = '123456';
            }
        }
    </script>
</body>
</html>