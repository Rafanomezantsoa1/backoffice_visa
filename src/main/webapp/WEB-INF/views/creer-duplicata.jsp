<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Créer un Duplicata</title>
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
            <h1> Créer un Duplicata</h1>
            <p>Formulaire de création d'un duplicata de visa</p>
        </div>

        <div class="content">
            <!-- Information -->
            <div class="card">
                <div class="card-header">
                    <h2> Informations</h2>
                </div>
                <div class="card-body" style="background-color: #e3f2fd; border-left: 4px solid #2196f3;">
                    <p>Remplissez ce formulaire pour créer un duplicata de visa.</p>
                    <p>Le système vérifiera automatiquement :</p>
                    <ul style="margin-left: 20px; margin-top: 8px;">
                        <li>✓ Que le passeport existe</li>
                        <li>✓ Qu'un visa est associé au passeport</li>
                        <li>✓ Que le visa n'a pas expiré</li>
                    </ul>
                </div>
            </div>

            <!-- Messages d'erreur -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    <div class="alert-icon"></div>
                    <div class="alert-content">${error}</div>
                </div>
            </c:if>

            <!-- Formulaire -->
            <div class="card">
                <div class="card-header">
                    <h2> Formulaire</h2>
                </div>
                <div class="card-body">
                    <form action="/duplicatas/creer" method="post" class="form">
                        <div class="form-group">
                            <label for="numeroPasseport" class="form-label">Numéro de Passeport *</label>
                            <input type="text" 
                                   id="numeroPasseport" 
                                   name="numeroPasseport" 
                                   class="form-control"
                                   value="${numeroPasseport}" 
                                   placeholder="Ex: AB123456" 
                                   required>
                        </div>

                        <div class="form-group">
                            <label for="cause" class="form-label">Motif du Duplicata *</label>
                            <textarea id="cause" 
                                      name="cause" 
                                      class="form-control"
                                      rows="5"
                                      placeholder="Décrivez la raison de la demande (perte, vol, détérioration, etc.)"
                                      required>${cause}</textarea>
                        </div>

                        <!-- Boutons -->
                        <div class="form-group mt-3">
                            <button type="submit" class="btn btn-success"> Créer le Duplicata</button>
                            <a href="/duplicatas/liste" class="btn btn-secondary">← Annuler</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="/WEB-INF/views/js/main.js"></script>

</body>

