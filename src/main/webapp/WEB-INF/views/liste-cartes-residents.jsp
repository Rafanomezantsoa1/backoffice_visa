<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Cartes Résidentes</title>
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
            <h1> Cartes Résidentes</h1>
            <p>Liste des cartes de résidents générées</p>
        </div>

        <div class="content">
            <!-- Statistiques -->
            <div class="card mb-3">
                <div class="card-body flex-between">
                    <div>
                        <strong style="font-size: 1.25rem; color: var(--primary-color);">Total: ${total} carte(s)</strong>
                    </div>
                </div>
            </div>

            <!-- Liste des cartes -->
            <c:choose>
                <c:when test="${empty cartes}">
                    <div class="empty-state">
                        <div class="empty-state-icon"></div>
                        <div class="empty-state-text">Aucune carte résident trouvée</div>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>ID Carte</th>
                                <th>Numéro de Carte</th>
                                <th>Date Délivrance</th>
                                <th>Date Expiration</th>
                                <th>Demandeur</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="carte" items="${cartes}">
                                <tr>
                                    <td>
                                        <span class="badge badge-primary">#${carte.id}</span>
                                    </td>
                                    <td>
                                        <strong>${carte.numero}</strong>
                                    </td>
                                    <td>
                                        ${carte.dateDelivrance}
                                    </td>
                                    <td>
                                        ${carte.dateExpiration}
                                    </td>
                                    <td>
                                        <c:if test="${carte.demande != null && carte.demande.passeportDemandeur != null}">
                                            ${carte.demande.passeportDemandeur.demandeur.nom} ${carte.demande.passeportDemandeur.demandeur.prenom}
                                        </c:if>
                                        <c:if test="${carte.demande == null}">
                                            N/A
                                        </c:if>
                                    </td>
                                    <td class="flex" style="gap: 0.25rem;">
                                        <a href="/cartes-residents/detail/${carte.id}" class="btn btn-small btn-secondary">👁️</a>
                                        <c:if test="${carte.demande != null}">
                                            <a href="/demandes/detail/${carte.demande.id}" class="btn btn-small btn-secondary">📋</a>
                                        </c:if>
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
