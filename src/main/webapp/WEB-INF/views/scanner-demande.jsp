<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Scanner les Documents</title>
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
                <li><a href="/demande-duplicata">Demande Duplicata</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1> Scanner les Documents</h1>
            <p>Demande #${demande.id}</p>
        </div>

        <div class="content">
            <!-- Affichage des erreurs -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    <div class="alert-icon"></div>
                    <div class="alert-content">
                        <strong>Erreur:</strong> ${error}
                    </div>
                </div>
            </c:if>

            <!-- Informations Demande -->
            <div class="card">
                <div class="card-header">
                    <h2>Informations de la Demande</h2>
                </div>
                <div class="card-body">
                    <div class="grid grid-2">
                        <div>
                            <p><strong>Statut:</strong> <span class="badge badge-info">${demande.statut.nom}</span></p>
                        </div>
                        <div>
                            <p><strong>Type de Visa:</strong> ${demande.typeVisa.nom}</p>
                        </div>
                    </div>
                    <p class="mt-2">
                        <em> Vous devez scanner TOUS les documents obligatoires avant de pouvoir valider la demande.</em>
                    </p>
                </div>
            </div>

            <!-- Formulaire d'upload -->
            <div class="card">
                <div class="card-header">
                    <h2> Sélectionner les Documents</h2>
                </div>
                <div class="card-body">
                    <form action="/demandes/scanner/${demande.id}" method="post" enctype="multipart/form-data" class="form">
                        <p class="text-muted mb-2">Les fichiers doivent être au format PDF ou image (JPG, PNG)</p>
                        
                        <c:forEach var="doc" items="${documents}" varStatus="status">
                            <div class="form-group">
                                <label class="form-label">${doc.nom}</label>
                                <input type="file" name="files" class="form-control" accept=".pdf,.jpg,.jpeg,.png" required>
                                <input type="hidden" name="document_ids" value="${doc.id}">
                                <input type="hidden" name="document_names" value="${doc.nom}">
                            </div>
                        </c:forEach>
                        
                        <div class="form-group mt-3">
                            <button type="submit" class="btn btn-success"> Confirmer le Scan</button>
                            <a href="/demandes/detail/${demande.id}" class="btn btn-secondary">Annuler</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="/WEB-INF/views/js/main.js"></script>

</body>
</html>
