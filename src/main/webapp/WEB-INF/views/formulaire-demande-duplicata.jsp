<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demande de Duplicata de Visa</title>
    <style>
        .error-message { color: red; margin: 10px 0; padding: 10px; border: 1px solid red; background-color: #ffe6e6; }
        .error-item { margin: 5px 0; }
        .success-message { color: green; margin: 10px 0; padding: 10px; border: 1px solid green; background-color: #e6ffe6; }
    </style>
</head>
<body>

<h2>📋 Formulaire de demande de duplicata de visa</h2>

<!-- ================= NAVIGATION ================= -->
<div style="margin-bottom: 20px;">
    <a href="/accueil" style="display: inline-block; padding: 10px 15px; background-color: #007bff; color: white; text-decoration: none; border-radius: 5px; margin-right: 10px;">Retour à l'accueil</a>
    <a href="/demandes/liste" style="display: inline-block; padding: 10px 15px; background-color: #28a745; color: white; text-decoration: none; border-radius: 5px;">Voir mes demandes</a>
</div>

<!-- ================= AFFICHAGE DES ERREURS ================= -->
<c:if test="${not empty errors}">
    <div class="error-message">
        <strong>Erreurs de validation:</strong>
        <c:forEach var="error" items="${errors}">
            <div class="error-item">❌ ${error}</div>
        </c:forEach>
    </div>
</c:if>

<!-- ================= MESSAGE DE SUCCÈS ================= -->
<c:if test="${not empty successMessage}">
    <div class="success-message">
        <strong>✅ ${successMessage}</strong>
    </div>
</c:if>

<form action="saveDemandeDuplicata" method="post">

    <!-- ================= MOTIF DUPLICATA ================= -->
    <h3>Motif de la demande de duplicata</h3>
    
    Raison du duplicata *:<br>
    <textarea name="cause_duplicata" required style="width: 100%; min-height: 80px;"></textarea><br><br>

    <!-- ================= DATE DEMANDE ================= -->
    Date demande :
    <input type="date" name="date_demande" required><br><br>

    <!-- ================= PERSONNE ================= -->
    <h3>Informations personnelles</h3>

    Nom :
    <input type="text" name="nom" required><br><br>

    Prénom :
    <input type="text" name="prenom" required><br><br>

    Date de naissance :
    <input type="date" name="date_naissance"><br><br>

    Sexe :
    <select name="sexe">
        <option value="Homme">Homme</option>
        <option value="Femme">Femme</option>
    </select><br><br>

    Contact :
    <input type="text" name="telephone"><br><br>

    Email :
    <input type="email" name="email"><br><br>

    Adresse Madagascar :
    <input type="text" name="adresse_mada"><br><br>

    <!-- ================= NATIONALITES ================= -->
    <h3>Nationalités</h3>

    <c:forEach var="nat" items="${nationalites}">
        <input type="checkbox" name="nationalites" value="${nat.id}"> ${nat.libelle}<br>
    </c:forEach><br>

    <!-- ================= PASSEPORT ================= -->
    <h3>Passeport</h3>

    Numéro :
    <input type="text" name="numero_passeport"><br><br>

    Date de délivrance :
    <input type="date" name="date_pass"><br><br>

    <!-- ================= SITUATION FAMILIALE ================= -->
    <h3>Situation familiale</h3>

    <select name="situation_familiale">
        <c:forEach var="sf" items="${situationsFamiliales}">
            <option value="${sf.id}">${sf.situation}</option>
        </c:forEach>
    </select><br><br>

    <!-- ================= DOCUMENTS ================= -->
    <h3>Documents à fournir</h3>

    <c:forEach var="doc" items="${documents}">
        <input type="checkbox" name="documents" value="${doc.id}"> ${doc.nom}<br>
    </c:forEach><br>

    <!-- ================= BOUTONS ================= -->
    <button type="submit" style="padding: 10px 20px; background-color: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer;">Soumettre Demande</button>
    <button type="reset" style="padding: 10px 20px; background-color: #6c757d; color: white; border: none; border-radius: 5px; cursor: pointer;">Réinitialiser</button>
</form>

</body>
</html>
