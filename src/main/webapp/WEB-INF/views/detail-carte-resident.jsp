<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détail Carte Résident</title>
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
            <h1> Détail de la Carte Résident</h1>
            <p>#${carte.id}</p>
        </div>

        <div class="content">
            <!-- Informations de la Carte -->
            <div class="card">
                <div class="card-header">
                    <h2> Informations de la Carte</h2>
                </div>
                <div class="card-body">
                    <div class="grid grid-2">
                        <div class="info-item">
                            <div class="info-label">Numéro de Carte</div>
                            <div class="info-value"><strong>${carte.numero}</strong></div>
                        </div>
                        <div class="info-item">
                            <div class="info-label">ID Carte</div>
                            <div class="info-value"><span class="badge badge-primary">#${carte.id}</span></div>
                        </div>
                        <div class="info-item">
                            <div class="info-label">Date Délivrance</div>
                            <div class="info-value"><strong>${carte.dateDelivrance}</strong></div>
                        </div>
                        <div class="info-item">
                            <div class="info-label">Date Expiration</div>
                            <div class="info-value"><strong>${carte.dateExpiration}</strong></div>
                        </div>
                    </div>
                </div>
            </div>

            <c:if test="${carte.demande != null}">
                <!-- Informations de la Demande -->
                <div class="card">
                    <div class="card-header">
                        <h2> Informations de la Demande</h2>
                    </div>
                    <div class="card-body">
                        <div class="grid grid-2">
                            <div class="info-item">
                                <div class="info-label">ID Demande</div>
                                <div class="info-value"><span class="badge badge-primary">#${carte.demande.id}</span></div>
                            </div>
                            <div class="info-item">
                                <div class="info-label">Type de Visa</div>
                                <div class="info-value">${carte.demande.typeVisa.nom}</div>
                            </div>
                            <div class="info-item">
                                <div class="info-label">Catégorie</div>
                                <div class="info-value">${carte.demande.categorieVisa.nom}</div>
                            </div>
                            <div class="info-item">
                                <div class="info-label">Statut</div>
                                <div class="info-value">
                                    <c:choose>
                                        <c:when test="${carte.demande.statut.id == 1}">
                                            <span class="badge badge-success">${carte.demande.statut.nom}</span>
                                        </c:when>
                                        <c:when test="${carte.demande.statut.id == 2}">
                                            <span class="badge badge-warning">${carte.demande.statut.nom}</span>
                                        </c:when>
                                        <c:when test="${carte.demande.statut.id == 3}">
                                            <span class="badge badge-info">${carte.demande.statut.nom}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">${carte.demande.statut.nom}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Informations du Demandeur -->
                <c:if test="${carte.demande.passeportDemandeur != null && carte.demande.passeportDemandeur.demandeur != null}">
                    <div class="card">
                        <div class="card-header">
                            <h2> Informations du Demandeur</h2>
                        </div>
                        <div class="card-body">
                            <div class="grid grid-2">
                                <div class="info-item">
                                    <div class="info-label">Nom</div>
                                    <div class="info-value">${carte.demande.passeportDemandeur.demandeur.nom}</div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Prénom</div>
                                    <div class="info-value">${carte.demande.passeportDemandeur.demandeur.prenom}</div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Email</div>
                                    <div class="info-value">${carte.demande.passeportDemandeur.demandeur.email}</div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Téléphone</div>
                                    <div class="info-value">${carte.demande.passeportDemandeur.demandeur.telephone}</div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Passeport</div>
                                    <div class="info-value">${carte.demande.passeportDemandeur.numeroPasseport}</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:if>
            </c:if>

            <!-- Actions -->
            <div class="card">
                <div class="card-body">
                    <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                        <c:if test="${carte.demande != null}">
                            <a href="/demandes/detail/${carte.demande.id}" class="btn btn-primary"> Voir la Demande</a>
                        </c:if>
                        <a href="/cartes-residents/liste" class="btn btn-secondary"> Retour à la Liste</a>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <script src="/WEB-INF/views/js/main.js"></script>

</body>
</html>
