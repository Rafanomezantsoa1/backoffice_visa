<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier la Demande de Visa</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <!-- ================== NAVBAR ================== -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand"> Visa Management System</div>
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
            <h1> Modifier la Demande</h1>
            <p>Mettez à jour les informations de votre demande de visa</p>
        </div>

        <div class="content">
            <!-- Affichage des erreurs -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger mb-3">
                    <div class="alert-icon"></div>
                    <div class="alert-content">${error}</div>
                </div>
            </c:if>

            <!-- Information sur le dossier -->
            <div class="card mb-3">
                <div class="card-header"> Informations du Dossier</div>
                <div class="card-body">
                    <div class="form-row">
                        <div><strong>ID Dossier:</strong> ${demande.id}</div>
                        <div><strong>Statut:</strong> <span class="badge badge-info">${demande.statut.nom}</span></div>
                    </div>
                    <div class="form-row" style="margin-top: 1rem;">
                        <div><strong>Type de Visa:</strong> ${demande.typeVisa.nom}</div>
                        <div><strong>Catégorie:</strong> ${demande.categorieVisa.nom}</div>
                    </div>
                </div>
            </div>            <!-- Formulaire de modification -->
            <form action="/demandes/modifier/${demande.id}" method="post" class="form">

                <!-- Informations personnelles -->
                <div class="card mb-3">
                    <div class="card-header">
                        <h2>👤 Informations personnelles</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="nom" class="form-label">Nom *</label>
                                <input type="text" id="nom" name="nom" class="form-control" value="${demande.passeportDemandeur.demandeur.nom}" required>
                            </div>
                            <div class="form-group">
                                <label for="prenom" class="form-label">Prénom</label>
                                <input type="text" id="prenom" name="prenom" class="form-control" value="${demande.passeportDemandeur.demandeur.prenom}">
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="telephone" class="form-label">Téléphone *</label>
                                <input type="text" id="telephone" name="telephone" class="form-control" value="${demande.passeportDemandeur.demandeur.telephone}" required>
                            </div>
                            <div class="form-group">
                                <label for="email" class="form-label">Email *</label>
                                <input type="email" id="email" name="email" class="form-control" value="${demande.passeportDemandeur.demandeur.email}" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="adresseMada" class="form-label">Adresse Madagascar *</label>
                            <textarea id="adresseMada" name="adresseMada" class="form-control" required>${demande.passeportDemandeur.demandeur.adresseMada}</textarea>
                        </div>
                    </div>
                </div>

                <!-- Documents fournis -->
                <div class="card mb-3">
                    <div class="card-header">
                        <h2> Documents fournis</h2>
                    </div>
                    <div class="card-body">
                        <p style="color: #666; margin-bottom: 1.5rem;">Cochez les documents que vous souhaitez fournir. Vous pouvez ajouter des documents facultatifs.</p>
                        <div style="border: 1px solid #ddd; padding: 1.5rem; border-radius: 5px; background-color: #f9f9f9;">
                            <c:forEach var="document" items="${documents}">
                                <div style="margin-bottom: 12px;">
                                    <input type="checkbox" name="documents" value="${document.id}" 
                                        <c:if test="${documentsFournis.contains(document.id)}">checked</c:if>>
                                    <label style="display: inline; margin-left: 8px; font-weight: normal;">
                                        ${document.nom}
                                    </label>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>

                <!-- Informations en lecture seule -->
                <div class="card mb-3">
                    <div class="card-header">
                        <h2> Informations non-modifiables</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="dateNaissance" class="form-label">Date de naissance</label>
                                <input type="date" id="dateNaissance" value="${demande.passeportDemandeur.demandeur.dateNaissance}" class="form-control" style="background-color: #f5f5f5; color: #666; cursor: not-allowed;" disabled>
                            </div>
                            <div class="form-group">
                                <label for="sexe" class="form-label">Sexe</label>
                                <input type="text" id="sexe" value="${demande.passeportDemandeur.demandeur.sexe}" class="form-control" style="background-color: #f5f5f5; color: #666; cursor: not-allowed;" disabled>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="numeroPasseport" class="form-label">Numéro de passeport</label>
                            <input type="text" id="numeroPasseport" value="${demande.passeportDemandeur.numeroPasseport}" class="form-control" style="background-color: #f5f5f5; color: #666; cursor: not-allowed;" disabled>
                        </div>
                    </div>
                </div>

                <!-- Boutons -->
                <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 2rem; flex-wrap: wrap;">
                    <button type="submit" class="btn btn-success"> Enregistrer les modifications</button>
                    <button type="button" class="btn btn-secondary" onclick="window.location.href='/demandes/liste'">❌ Annuler</button>
                </div>

            </form>

            <!-- Formulaire de validation (séparé pour POST à /valider) -->
            <form action="/demandes/valider/${demande.id}" method="post" style="margin-top: 1.5rem; text-align: center;">
                <button type="submit" class="btn btn-primary"> Valider cette demande</button>
            </form>
        </div>
    </div>

    <script src="/WEB-INF/views/js/main.js"></script>
</body>
</html>
