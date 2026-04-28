<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Valider Demande de Visa</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #28a745 0%, #218838 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .header h1 {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 10px;
        }
        .header p {
            opacity: 0.9;
            font-size: 14px;
        }
        .content {
            padding: 30px;
        }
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
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }
        input[type="date"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            font-family: Arial, sans-serif;
        }
        input[type="date"]:focus {
            outline: none;
            border-color: #28a745;
            box-shadow: 0 0 5px rgba(40, 167, 69, 0.3);
        }
        .error-message {
            color: #d32f2f;
            margin: 15px 0;
            padding: 15px;
            border: 1px solid #d32f2f;
            background-color: #ffebee;
            border-radius: 5px;
            font-size: 14px;
        }
        .success-message {
            color: #155724;
            margin: 15px 0;
            padding: 15px;
            border: 1px solid #28a745;
            background-color: #d4edda;
            border-radius: 5px;
            font-size: 14px;
        }
        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 30px;
            justify-content: center;
            flex-wrap: wrap;
        }
        button {
            padding: 12px 30px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }
        .btn-submit {
            background-color: #28a745;
            color: white;
        }
        .btn-submit:hover {
            background-color: #218838;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
        .btn-cancel {
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            display: inline-block;
            padding: 12px 30px;
        }
        .btn-cancel:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }
        .requirement {
            font-size: 13px;
            color: #666;
            margin-top: 5px;
        }
        .requirement-met {
            color: #28a745;
            font-weight: 600;
        }
        .divider {
            border-top: 1px solid #e9ecef;
            margin: 20px 0;
        }
    </style>
</head>
<body>

<div class="container">
    <!-- En-tête -->
    <div class="header">
        <h1>📅 Validation & Dates du Visa</h1>
        <p>Insérez les dates de validité du visa</p>
    </div>

    <div class="content">

        <!-- Informations de la demande -->
        <div class="info-section">
            <h3>📋 Informations de la Demande</h3>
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
            <div class="error-message">
                ❌ ${error}
            </div>
        </c:if>

        <c:if test="${not empty success}">
            <div class="success-message">
                ✅ ${success}
            </div>
        </c:if>

        <div class="divider"></div>

        <!-- Formulaire des dates -->
        <form method="POST" action="/demandes/valider/${demande.id}">

            <div class="form-group">
                <label for="dateDelivrance">📅 Date de Délivrance</label>
                <input 
                    type="date" 
                    id="dateDelivrance" 
                    name="dateDelivrance" 
                    required
                    min="1900-01-01"
                    max=""
                >
                <div class="requirement">
                    ✓ Obligatoire: Date du jour ou antérieure
                </div>
            </div>

            <div class="form-group">
                <label for="dateExpiration">📅 Date d'Expiration</label>
                <input 
                    type="date" 
                    id="dateExpiration" 
                    name="dateExpiration" 
                    required
                    min="1900-01-01"
                >
                <div class="requirement">
                    ✓ Obligatoire: Date après la date de délivrance
                </div>
            </div>

            <div class="divider"></div>

            <!-- Boutons -->
            <div class="buttons">
                <button type="submit" class="btn-submit">✅ Valider & Créer Visa</button>
                <a href="/demandes/detail/${demande.id}" class="btn-cancel">← Annuler</a>
            </div>

        </form>

    </div>

</div>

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
                alert('❌ Erreur: La date d\'expiration doit être après la date de délivrance!');
                return false;
            }

            if (!dateDelivranceInput.value || !dateExpirationInput.value) {
                e.preventDefault();
                alert('❌ Erreur: Les deux dates sont obligatoires!');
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
                    dateExpirationInput.style.borderColor = '#d32f2f';
                } else {
                    dateExpirationInput.style.borderColor = '#ddd';
                }
            }
        });

        dateExpirationInput.addEventListener('change', function() {
            if (dateDelivranceInput.value) {
                const dateDelivrance = new Date(dateDelivranceInput.value);
                const dateExpiration = new Date(this.value);
                
                if (dateDelivrance >= dateExpiration) {
                    this.style.borderColor = '#d32f2f';
                } else {
                    this.style.borderColor = '#ddd';
                }
            }
        });
    });
</script>

</body>
</html>
