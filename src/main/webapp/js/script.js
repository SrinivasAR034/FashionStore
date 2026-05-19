// ====================================
// Fashion Store - Client-Side Scripts
// ====================================

document.addEventListener("DOMContentLoaded", () => {

    // ─── Mobile Menu Toggle ──────────────────────
    const mobileMenuBtn = document.getElementById('mobileMenuBtn');
    const mobileMenu = document.getElementById('mobileMenu');

    if (mobileMenuBtn && mobileMenu) {
        mobileMenuBtn.addEventListener('click', toggleMobileMenu);
    }

    // ─── Navbar Scroll Shadow ────────────────────
    const mainNav = document.getElementById('mainNav');
    if (mainNav) {
        window.addEventListener('scroll', () => {
            if (window.scrollY > 10) {
                mainNav.classList.add('shadow-2xl');
                mainNav.style.backdropFilter = 'blur(12px)';
            } else {
                mainNav.classList.remove('shadow-2xl');
                mainNav.style.backdropFilter = '';
            }
        });
    }
    // ─── Auto-hide Alerts ────────────────────────
    const alerts = document.querySelectorAll('.bg-red-50, .bg-green-50, .bg-amber-50');
    if (alerts.length > 0) {
        setTimeout(() => {
            alerts.forEach(alert => {
                alert.style.transition = 'opacity 0.4s ease-out';
                alert.style.opacity = '0';
                setTimeout(() => alert.style.display = 'none', 400);
            });
        }, 5000);
    }

    // ─── Cart Quantity Auto-Submit ────────────────
    const qtyInputs = document.querySelectorAll('.cart-qty-input');
    qtyInputs.forEach(input => {
        input.addEventListener('change', function () {
            this.closest('form').submit();
        });
    });
});

// ─── Toggle Mobile Menu ──────────────────────────
function toggleMobileMenu() {
    const mobileMenu = document.getElementById('mobileMenu');
    const menuIcon = document.getElementById('menuIcon');

    if (!mobileMenu) return;

    const isHidden = mobileMenu.classList.contains('hidden');

    if (isHidden) {
        mobileMenu.classList.remove('hidden');
        mobileMenu.style.maxHeight = '0';
        mobileMenu.style.overflow = 'hidden';
        mobileMenu.style.transition = 'max-height 0.3s ease-out';
        requestAnimationFrame(() => {
            mobileMenu.style.maxHeight = mobileMenu.scrollHeight + 'px';
        });
    } else {
        mobileMenu.style.maxHeight = '0';
        setTimeout(() => {
            mobileMenu.classList.add('hidden');
            mobileMenu.style.maxHeight = '';
            mobileMenu.style.overflow = '';
            mobileMenu.style.transition = '';
        }, 300);
    }

    // Animate hamburger icon
    if (menuIcon) {
        if (isHidden) {
            menuIcon.setAttribute('d', 'M6 18L18 6M6 6l12 12'); // X icon
        } else {
            menuIcon.setAttribute('d', 'M4 6h16M4 12h16M4 18h16'); // Hamburger
        }
    }
}
