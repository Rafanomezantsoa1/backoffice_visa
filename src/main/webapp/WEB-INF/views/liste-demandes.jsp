<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Demandes de Visa</title>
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
            <h1> Liste des Demandes de Visa</h1>
            <p>Gérez et suivez vos demandes de visa</p>
        </div>

        <div class="content">
            <!-- Filtre par Statut -->
            <div class="card mb-3">
                <div class="card-header">🔍 Filtrer par Statut</div>
                <div class="card-body">
                    <div class="flex" style="flex-wrap: wrap; gap: 0.5rem;">
                        <c:set var="filterParam" value="${param.filtre}" />
                        <a href="/demandes/liste" class="btn <c:if test='${empty filterParam}'>btn-primary</c:if><c:if test='${not empty filterParam}'>btn-secondary</c:if>"> Tous</a>
                        <a href="/demandes/liste?filtre=1" class="btn <c:if test='${filterParam == \"1\"}'>btn-primary</c:if><c:if test='${filterParam != \"1\"}'>btn-secondary</c:if>"> Dossier créé</a>
                        <a href="/demandes/liste?filtre=2" class="btn <c:if test='${filterParam == \"2\"}'>btn-primary</c:if><c:if test='${filterParam != \"2\"}'>btn-secondary</c:if>"> Scanné</a>
                        <a href="/demandes/liste?filtre=3" class="btn <c:if test='${filterParam == \"3\"}'>btn-primary</c:if><c:if test='${filterParam != \"3\"}'>btn-secondary</c:if>">Délivré</a>
                        <a href="/demandes/liste?filtre=4" class="btn <c:if test='${filterParam == \"4\"}'>btn-primary</c:if><c:if test='${filterParam != \"4\"}'>btn-secondary</c:if>"> Refusé</a>
                    </div>
                </div>
            </div>

            <!-- Statistiques -->
            <div class="card mb-3">
                <div class="card-body flex-between">
                    <div>
                        <strong style="font-size: 1.25rem; color: var(--primary-color);">Total: ${total} demande(s)</strong>
                    </div>
                    <a href="/" class="btn btn-success"> Nouvelle Demande</a>
                </div>
            </div>

            <!-- Liste des demandes -->
            <c:choose>
                <c:when test="${empty demandes}">
                    <div class="empty-state">
                        <div class="empty-state-icon"></div>
                        <div class="empty-state-text">Aucune demande trouvée</div>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Demandeur</th>
                                <th>Type</th>
                                <th>Catégorie</th>
                                <th>Statut</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="demande" items="${demandes}">
                                <tr>
                                    <td><span class="badge badge-primary">#${demande.id}</span></td>
                                    <td>
                                        ${demande.passeportDemandeur.demandeur.nom}
                                        ${demande.passeportDemandeur.demandeur.prenom}
                                    </td>
                                    <td>${demande.typeVisa.nom}</td>
                                    <td>${demande.categorieVisa.nom}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${demande.statut.id == 1}">
                                                <span class="badge badge-success"> ${demande.statut.nom}</span>
                                            </c:when>
                                            <c:when test="${demande.statut.id == 2}">
                                                <span class="badge badge-warning"> ${demande.statut.nom}</span>
                                            </c:when>
                                            <c:when test="${demande.statut.id == 3}">
                                                <span class="badge badge-info"> ${demande.statut.nom}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-danger"> ${demande.statut.nom}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="flex" style="gap: 0.25rem;">
                                        <a href="/demandes/detail/${demande.id}" class="btn btn-small btn-secondary">👁️</a>
                                        <button type="button" onclick="showQrModal(${demande.id})" class="btn btn-small btn-secondary">🔳 QR</button>
                                        <a href="/demandes/modifier/${demande.id}" class="btn btn-small btn-secondary">✏️</a>
                                        <c:choose>
                                            <c:when test="${demande.statut.id == 1}">
                                                <a href="/demandes/scanner/${demande.id}" class="btn btn-small btn-warning">📁</a>
                                            </c:when>
                                            <c:when test="${demande.statut.id == 2}">
                                                <a href="/demandes/valider/${demande.id}" class="btn btn-small btn-success">✅</a>
                                            </c:when>
                                        </c:choose>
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
    <!-- QR Modal -->
    <div id="qrModal" style="display:none;">
        <div id="qrBackdrop" style="position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:9998;" onclick="hideQrModal()"></div>
        <div style="position:fixed;left:50%;top:50%;transform:translate(-50%,-50%);background:#fff;padding:16px;border-radius:8px;z-index:9999;max-width:90%;width:360px;box-shadow:0 8px 24px rgba(0,0,0,0.2)">
            <button style="float:right;border:none;background:transparent;font-size:18px;cursor:pointer" onclick="hideQrModal()">✖</button>
            <h3 style="margin:0 0 8px 0">QR code</h3>
            <div style="text-align:center">
                <img id="qrModalImg" src="" alt="QR code" style="max-width:100%;height:auto;border:1px solid #eee;padding:6px;background:#fff;border-radius:6px" />
            </div>
            <div style="text-align:center;margin-top:8px">
                <a id="qrModalLink" href="#" target="_blank" style="display:inline-block;padding:8px 12px;background:#0b5ea8;color:#fff;border-radius:6px;text-decoration:none">Ouvrir en grand</a>
            </div>
        </div>
    </div>

    <script>
        function showQrModal(id) {
            var src = '/demandes/qr/' + id;
            document.getElementById('qrModalImg').src = src;
            document.getElementById('qrModalLink').href = src;
            document.getElementById('qrModal').style.display = 'block';
        }
        function hideQrModal() {
            document.getElementById('qrModal').style.display = 'none';
            document.getElementById('qrModalImg').src = '';
            document.getElementById('qrModalLink').href = '#';
        }
    </script>

    <script src="/WEB-INF/views/js/main.js"></script>
</body>
</html>
