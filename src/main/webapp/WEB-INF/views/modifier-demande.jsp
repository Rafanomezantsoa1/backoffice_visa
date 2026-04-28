<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier la Demande de Visa</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 3px solid #007bff;
            padding-bottom: 15px;
        }
        h1 {
            color: #333;
            font-size: 28px;
        }
        .back-link {
            display: inline-block;
            padding: 10px 15px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
        }
        .back-link:hover {
            background-color: #5a6268;
        }
        .error-message {
            color: red;
            margin: 15px 0;
            padding: 15px;
            border: 1px solid red;
            background-color: #ffe6e6;
            border-radius: 5px;
        }
        .success-message {
            color: green;
            margin: 15px 0;
            padding: 15px;
            border: 1px solid green;
            background-color: #e6ffe6;
            border-radius: 5px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }
        input[type="text"],
        input[type="email"],
        input[type="date"],
        select,
        textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: Arial, sans-serif;
        }
        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="date"]:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 5px rgba(0,123,255,0.3);
        }
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 30px;
            justify-content: center;
        }
        button {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-submit {
            background-color: #28a745;
            color: white;
        }
        .btn-submit:hover {
            background-color: #218838;
        }
        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #5a6268;
        }
        .info-box {
            background-color: #e7f3ff;
            border-left: 4px solid #007bff;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
        }
        .info-box p {
            margin: 5px 0;
            color: #333;
        }
        .read-only {
            background-color: #f5f5f5;
            color: #666;
            cursor: not-allowed;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1>✏️ Modifier la Demande</h1>
        <a href="/demandes/liste" class="back-link">← Retour à la liste</a>
    </div>

    <!-- Affichage des erreurs -->
    <c:if test="${not empty error}">
        <div class="error-message">
            ❌ ${error}
        </div>
    </c:if>

    <!-- Information sur le dossier -->
    <div class="info-box">
        <p><strong>ID Dossier:</strong> ${demande.id}</p>
        <p><strong>Statut:</strong> ${demande.statut.nom}</p>
        <p><strong>Type de Visa:</strong> ${demande.typeVisa.nom}</p>
        <p><strong>Catégorie:</strong> ${demande.categorieVisa.nom}</p>
    </div>

    <!-- Formulaire de modification -->
    <form action="/demandes/modifier/${demande.id}" method="post">

        <!-- Informations personnelles -->
        <h3 style="margin-top: 30px; margin-bottom: 15px; color: #007bff;">Informations personnelles</h3>

        <div class="form-row">
            <div class="form-group">
                <label for="nom">Nom *</label>
                <input type="text" id="nom" name="nom" value="${demande.passeportDemandeur.demandeur.nom}" required>
            </div>
            <div class="form-group">
                <label for="prenom">Prénom</label>
                <input type="text" id="prenom" name="prenom" value="${demande.passeportDemandeur.demandeur.prenom}">
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="telephone">Téléphone *</label>
                <input type="text" id="telephone" name="telephone" value="${demande.passeportDemandeur.demandeur.telephone}" required>
            </div>
            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" value="${demande.passeportDemandeur.demandeur.email}" required>
            </div>
        </div>        <div class="form-group">
            <label for="adresseMada">Adresse Madagascar *</label>
            <textarea id="adresseMada" name="adresseMada" required>${demande.passeportDemandeur.demandeur.adresseMada}</textarea>
        </div>

        <!-- Documents fournis -->
        <h3 style="margin-top: 30px; margin-bottom: 15px; color: #007bff;">📄 Documents fournis</h3>

        <div class="form-group">
            <p style="color: #666; margin-bottom: 15px;">Cochez les documents que vous souhaitez fournir. Vous pouvez ajouter des documents facultatifs.</p>
            <div style="border: 1px solid #ddd; padding: 15px; border-radius: 5px; background-color: #f9f9f9;">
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

        <!-- Informations en lecture seule -->
        <h3 style="margin-top: 30px; margin-bottom: 15px; color: #007bff;">Informations non-modifiables</h3>

        <div class="form-row">
            <div class="form-group">
                <label for="dateNaissance">Date de naissance</label>
                <input type="date" id="dateNaissance" value="${demande.passeportDemandeur.demandeur.dateNaissance}" class="read-only" disabled>
            </div>
            <div class="form-group">
                <label for="sexe">Sexe</label>
                <input type="text" id="sexe" value="${demande.passeportDemandeur.demandeur.sexe}" class="read-only" disabled>
            </div>
        </div>

        <div class="form-group">
            <label for="numeroPasseport">Numéro de passeport</label>
            <input type="text" id="numeroPasseport" value="${demande.passeportDemandeur.numeroPasseport}" class="read-only" disabled>
        </div>        <!-- Boutons -->
        <div class="buttons">
            <button type="submit" class="btn-submit">💾 Enregistrer les modifications</button>
            <button type="button" class="btn-cancel" onclick="window.location.href='/demandes/liste'">❌ Annuler</button>
        </div>

    </form>

    <!-- Formulaire de validation (séparé pour POST à /valider) -->
    <form action="/demandes/valider/${demande.id}" method="post" style="margin-top: 15px; text-align: center;">
        <button type="submit" class="btn-submit" style="background-color: #28a745;">✅ Valider cette demande</button>
    </form>

</div>

</body>
</html>
