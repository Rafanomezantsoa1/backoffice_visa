<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Duplicatas</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

    <!-- ================== NAVBAR ================== -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand">Visa Management System</div>
            <div class="hamburger">
                <span></span><span></span><span></span>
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

    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1> Duplicatas</h1>
            <p>Liste des demandes de duplicatas de visa</p>
        </div>

        <div class="content">
            <!-- Statistiques et Actions -->
            <div class="card mb-3">
                <div class="card-body flex-between">
                    <div>
                        <strong style="font-size: 1.25rem; color: var(--primary-color);">Total: ${total} duplicata(s)</strong>
                    </div>
                    <a href="/duplicatas/creer" class="btn btn-success"> Nouveau</a>
                </div>
            </div>

            <!-- Message de succès -->
            <c:if test="${not empty param.success}">
                <div class="alert alert-success">
                    <div class="alert-icon"></div>
                    <div class="alert-content">Duplicata créé avec succès !</div>
                </div>
            </c:if>

            <!-- Liste des duplicatas -->
            <c:choose>
                <c:when test="${empty duplicatas}">
                    <div class="empty-state">
                        <div class="empty-state-icon"></div>
                        <div class="empty-state-text">Aucun duplicata pour le moment</div>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Demandeur</th>
                                <th>Passeport</th>
                                <th>Visa ID</th>
                                <th>Motif</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="duplicata" items="${duplicatas}">
                                <tr>
                                    <td><span class="badge badge-primary">#${duplicata.id}</span></td>
                                    <td>
                                        ${duplicata.passeportDemandeur.demandeur.nom}
                                        ${duplicata.passeportDemandeur.demandeur.prenom}
                                    </td>
                                    <td><strong>${duplicata.passeportDemandeur.numeroPasseport}</strong></td>
                                    <td><span class="badge badge-secondary">#${duplicata.visa.id}</span></td>
                                    <td>${duplicata.cause}</td>
                                    <td class="flex" style="gap: 0.25rem;">
                                        <a href="/duplicatas/detail/${duplicata.id}" class="btn btn-small btn-secondary">👁️</a>
                                        <a href="/visas/detail/${duplicata.visa.id}" class="btn btn-small btn-secondary">📄</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <p>&copy; 2024-2026 Système de Gestion de Demandes de Visa. Tous droits réservés.</p>
    </footer>

    <script src="/WEB-INF/views/js/main.js"></script>

</body>
</html>
