document.addEventListener('DOMContentLoaded', function () {
    // ================== User dropdown ==================
    const userBtn = document.getElementById('userBtn');
    const dropdownMenu = document.getElementById('dropdownMenu');

    if (userBtn && dropdownMenu) {
        userBtn.addEventListener('click', () => dropdownMenu.classList.toggle('show'));
    }

    // ================== Mobile sidebar toggle ==================
    const mobileToggle = document.getElementById('mobileToggle');
    const sidebar = document.querySelector('.sidebar');
    const sidebarOverlay = document.getElementById('sidebarOverlay');

    if (mobileToggle && sidebar && sidebarOverlay) {
        mobileToggle.addEventListener('click', () => {
            sidebar.classList.toggle('open');
            sidebarOverlay.classList.toggle('active');
        });

        sidebarOverlay.addEventListener('click', () => {
            sidebar.classList.remove('open');
            sidebarOverlay.classList.remove('active');
        });
    }

    // ================== Submenu toggles ==================
    const dropdownToggles = document.querySelectorAll('.nav-dropdown .nav-toggle');
    dropdownToggles.forEach(toggle => {
        const parent = toggle.closest('.nav-dropdown');
        const submenu = parent.querySelector('.submenu');

        if (submenu) {
            toggle.addEventListener('click', () => {
                parent.classList.toggle('open');
            });

            // Auto open if current URL matches submenu links
            const links = submenu.querySelectorAll('a');
            links.forEach(link => {
                if (window.location.href.includes(link.getAttribute('href'))) {
                    parent.classList.add('open');
                }
            });
        }
    });

    // ================== Online Orders Badge Polling ==================
    const sidebarBadge = document.getElementById('sidebarBadge');
    if (sidebarBadge) {
        async function checkOnlineOrders() {
            try {
                const response = await fetch('/api/admin/dashboard/order-summary', {
                    headers: { 'Accept': 'application/json' }
                });
                if (response.ok) {
                    const res = await response.json();
                    const count = res.data?.unread_count || 0;
                    if (count > 0) {
                        sidebarBadge.textContent = count;
                        sidebarBadge.style.display = 'inline-block';
                    } else {
                        sidebarBadge.style.display = 'none';
                    }
                }
            } catch (e) {
                // Fail silently
            }
        }
        checkOnlineOrders();
        setInterval(checkOnlineOrders, 10000);
    }
});