<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Valider Demande de Visa</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .info-section {
            background-color: #f8f9fa;
            padding: 15px;
            border-left: 4px solid #28a745;
            margin-bottom: 25px;
            border-radius: 5px;
        }
        .info-section h3 {
            color: #28a745;
            font-size: 14px;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 10px;
        }
        .info-section p {
            color: #333;
            font-size: 14px;
            margin: 5px 0;
        }
        .info-label {
            font-weight: 600;
            color: #555;
        }
        .requirement {
            font-size: 13px;
            color: #666;
            margin-top: 5px;
        }
    </style>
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
                <li><a href="/">Accueil</a></li>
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
            <h1> Validation & Dates du Visa</h1>
            <p>Insérez les dates de validité du visa</p>
        </div>

        <div class="content">            <!-- Informations de la demande -->
            <div class="info-section">
                <h3> Informations de la Demande</h3>
                <p>
                    <span class="info-label">Numéro Demande:</span>
                    #${demande.id}
                </p>
                <p>
                    <span class="info-label">Demandeur:</span>
                    ${demande.passeportDemandeur.demandeur.prenom} ${demande.passeportDemandeur.demandeur.nom}
                </p>
                <p>
                    <span class="info-label">Type de Visa:</span>
                    ${demande.typeVisa.nom}
                </p>
                <p>
                    <span class="info-label">Catégorie:</span>
                    ${demande.categorieVisa.nom}
                </p>
            </div>

            <!-- Messages d'erreur -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    <div class="alert-icon"></div>
                    <div class="alert-content">${error}</div>
                </div>
            </c:if>

            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    <div class="alert-icon"></div>
                    <div class="alert-content">${success}</div>
                </div>
            </c:if>

            <!-- Formulaire des dates -->
            <div class="card">
                <div class="card-header">
                    <h2> Dates de Validité</h2>
                </div>
                <div class="card-body">
                    <form method="POST" action="/demandes/valider/${demande.id}" class="form">

                        <div class="form-group">
                            <label for="dateDelivrance" class="form-label"> Date de Délivrance</label>
                            <input 
                                type="date" 
                                id="dateDelivrance" 
                                name="dateDelivrance" 
                                class="form-control"
                                required
                                min="1900-01-01"
                                max=""
                            >
                            <div class="requirement">
                                ✓ Obligatoire: Date du jour ou antérieure
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="dateExpiration" class="form-label"> Date d'Expiration</label>
                            <input 
                                type="date" 
                                id="dateExpiration" 
                                name="dateExpiration" 
                                class="form-control"
                                required
                                min="1900-01-01"
                            >
                            <div class="requirement">
                                ✓ Obligatoire: Date après la date de délivrance
                            </div>
                        </div>

                        <div class="form-group mt-3">
                            <button type="submit" class="btn btn-success"> Valider & Créer Visa</button>
                            <a href="/demandes/detail/${demande.id}" class="btn btn-secondary">← Annuler</a>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>

    <script src="/WEB-INF/views/js/main.js"></script>
    <script>
        // Script pour valider les dates
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            const dateDelivranceInput = document.getElementById('dateDelivrance');
            const dateExpirationInput = document.getElementById('dateExpiration');

            // Définir la date maximale pour délivrance = aujourd'hui
            const today = new Date().toISOString().split('T')[0];
            dateDelivranceInput.setAttribute('max', today);

            // Valider avant soumission
            form.addEventListener('submit', function(e) {
                const dateDelivrance = new Date(dateDelivranceInput.value);
                const dateExpiration = new Date(dateExpirationInput.value);

                if (dateDelivrance >= dateExpiration) {
                    e.preventDefault();
                    alert(' Erreur: La date d\'expiration doit être après la date de délivrance!');
                    return false;
                }

                if (!dateDelivranceInput.value || !dateExpirationInput.value) {
                    e.preventDefault();
                    alert(' Erreur: Les deux dates sont obligatoires!');
                    return false;
                }

                return true;
            });

            // Validation en temps réel
            dateDelivranceInput.addEventListener('change', function() {
                if (dateExpirationInput.value) {
                    const dateDelivrance = new Date(this.value);
                    const dateExpiration = new Date(dateExpirationInput.value);
                    
                    if (dateDelivrance >= dateExpiration) {
                        dateExpirationInput.style.borderColor = '#dc3545';
                    } else {
                        dateExpirationInput.style.borderColor = '';
                    }
                }
            });

            dateExpirationInput.addEventListener('change', function() {
                if (dateDelivranceInput.value) {
                    const dateDelivrance = new Date(dateDelivranceInput.value);
                    const dateExpiration = new Date(this.value);
                    
                    if (dateDelivrance >= dateExpiration) {
                        this.style.borderColor = '#dc3545';
                    } else {
                        this.style.borderColor = '';
                    }
                }
            });
        });
    </script>

</body>
</html>
