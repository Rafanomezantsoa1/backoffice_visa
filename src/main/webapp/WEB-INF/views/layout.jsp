<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : 'Système de Gestion de Demandes de Visa'}</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='75' font-size='75'>🎫</text></svg>">
</head>
<body>
    <!-- ================== NAVBAR ================== -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand">
                Visa Management System
            </div>
            
            <div class="hamburger">
                <span></span>
                <span></span>
                <span></span>
            </div>
            
            <ul class="navbar-menu">
                <li><a href="/"> Accueil</a></li>
                <li><a href="/demandes/liste"> Mes Demandes</a></li>
                <li><a href="/visas/liste"> Visas Délivrés</a></li>
                <li><a href="/cartes-residents/liste"> Cartes Résidentes</a></li>
                <li><a href="/duplicatas/liste"> Duplicatas</a></li>
                <li><a href="/demande-duplicata"> Demande Duplicata</a></li>
            </ul>
        </div>
    </nav>

    <!-- ================== CONTENU PRINCIPAL ================== -->
    <div class="container">
        <!-- Messages de succès -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success fade-in">
                <div class="alert-icon"></div>
                <div class="alert-content">
                    <strong>Succès!</strong>
                    <p>${successMessage}</p>
                </div>
            </div>
        </c:if>

        <!-- Messages d'erreur -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger fade-in">
                <div class="alert-icon">❌</div>
                <div class="alert-content">
                    <strong>Erreur!</strong>
                    <p>${error}</p>
                </div>
            </div>
        </c:if>

        <!-- Erreurs multiples -->
        <c:if test="${not empty errors}">
            <div class="alert alert-danger fade-in">
                <div class="alert-icon">⚠️</div>
                <div class="alert-content">
                    <strong>Erreurs de validation:</strong>
                    <c:forEach var="err" items="${errors}">
                        <div>❌ ${err}</div>
                    </c:forEach>
                </div>
            </div>
        </c:if>

        <!-- Contenu de la page -->
        <div class="content">
            <jsp:include page="${contentPage}" />
        </div>
    </div>

    <!-- ================== FOOTER ================== -->
    <footer class="footer">
        <p>&copy; 2024-2026 Système de Gestion de Demandes de Visa. Tous droits réservés.</p>
        <p>Version 1.0 | Support: <a href="mailto:support@visa.mg" style="color: #17a2b8;">support@visa.mg</a></p>
    </footer>

    <script src="/WEB-INF/views/js/main.js"></script>
</body>
</html>
