// ================== NAVBAR HAMBURGER MENU ==================
document.addEventListener('DOMContentLoaded', function() {
    const hamburger = document.querySelector('.hamburger');
    const navbarMenu = document.querySelector('.navbar-menu');

    if (hamburger && navbarMenu) {
        hamburger.addEventListener('click', function() {
            hamburger.classList.toggle('active');
            navbarMenu.classList.toggle('active');
        });

        // Fermer le menu quand on clique sur un lien
        const navLinks = navbarMenu.querySelectorAll('a');
        navLinks.forEach(link => {
            link.addEventListener('click', function() {
                hamburger.classList.remove('active');
                navbarMenu.classList.remove('active');
            });
        });

        // Fermer le menu quand on clique ailleurs
        document.addEventListener('click', function(e) {
            if (!e.target.closest('.navbar-container')) {
                hamburger.classList.remove('active');
                navbarMenu.classList.remove('active');
            }
        });
    }
});

// ================== ANIMATIONS ==================
// Ajouter une animation fade-in aux éléments
window.addEventListener('load', function() {
    const elements = document.querySelectorAll('.card, .table, .alert');
    elements.forEach(el => {
        el.classList.add('fade-in');
    });
});

// ================== FORMULAIRES ==================
// Valider les formulaires avant soumission
document.querySelectorAll('form').forEach(form => {
    form.addEventListener('submit', function(e) {
        const inputs = this.querySelectorAll('[required]');
        let isValid = true;

        inputs.forEach(input => {
            if (!input.value.trim()) {
                input.style.borderColor = '#dc3545';
                isValid = false;
            } else {
                input.style.borderColor = '';
            }
        });

        if (!isValid) {
            e.preventDefault();
            alert('Veuillez remplir tous les champs obligatoires');
        }
    });
});

// ================== MESSAGES AUTOMATIQUES ==================
// Faire disparaître les messages d'alerte après 5 secondes
setTimeout(function() {
    const alerts = document.querySelectorAll('.alert-success, .alert-warning');
    alerts.forEach(alert => {
        setTimeout(() => {
            alert.style.transition = 'all 0.3s ease';
            alert.style.opacity = '0';
            setTimeout(() => {
                alert.remove();
            }, 300);
        }, 4700);
    });
}, 300);
