<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demande de Visa Transformable</title>
    <style>
        .error-message { color: red; margin: 10px 0; padding: 10px; border: 1px solid red; background-color: #ffe6e6; }
        .error-item { margin: 5px 0; }
        .success-message { color: green; margin: 10px 0; padding: 10px; border: 1px solid green; background-color: #e6ffe6; }
    </style>
</head>
<body>

<h2>Formulaire de demande de visa transformable</h2>

<!-- ================= NAVIGATION ================= -->
<div style="margin-bottom: 20px;">
    <a href="/demandes/liste" style="display: inline-block; padding: 10px 15px; background-color: #007bff; color: white; text-decoration: none; border-radius: 5px; margin-right: 10px;">📋 Mes Demandes</a>
    <a href="/visas/liste" style="display: inline-block; padding: 10px 15px; background-color: #28a745; color: white; text-decoration: none; border-radius: 5px; margin-right: 10px;">✅ Visas Délivrés</a>
    <a href="/duplicatas/liste" style="display: inline-block; padding: 10px 15px; background-color: #ff6b6b; color: white; text-decoration: none; border-radius: 5px; margin-right: 10px;">📋 Duplicatas</a>
    <a href="/demande-duplicata" style="display: inline-block; padding: 10px 15px; background-color: #6f42c1; color: white; text-decoration: none; border-radius: 5px;">📝 Demande Duplicata</a>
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

<form action="saveDemande" method="post">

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

    <input type="checkbox" name="nationalites" value="1"> Malagasy<br>
    <input type="checkbox" name="nationalites" value="2"> Française<br>
    <input type="checkbox" name="nationalites" value="3"> Autre<br><br>

    <!-- ================= PASSEPORT ================= -->
    <h3>Passeport</h3>

    Numéro :
    <input type="text" name="numero_passeport"><br><br>

    Date de délivrance :
    <input type="date" name="date_pass"><br><br>

    <!-- ================= SITUATION FAMILIALE ================= -->
    <h3>Situation familiale</h3>

    <select name="situation_familiale">
        <option value="1">Célibataire</option>
        <option value="2">Marié(e)</option>
        <option value="3">Divorcé(e)</option>
    </select><br><br>    <!-- ================= VISA ================= -->
    <h3>Type de visa</h3>

    Type :
    <select name="id_type_visa" id="typeVisa" onchange="updateDocuments()">
        <option value="">---</option>
        <option value="1">Transformable</option>
        <option value="2">Non-transformable</option>
    </select><br><br>

    Catégorie :
    <select name="categorie_visa" id="categorieVisa" onchange="updateDocuments()">
        <option value="">---</option>
        <option value="1">Travailleur</option>
        <option value="2">Investisseur</option>
    </select><br><br>

    <!-- ================= DOCUMENTS ================= -->
    <h3>Documents fournis</h3>

    <div id="documentsContainer">
        <c:forEach var="document" items="${documentsCat}">
            <input type="checkbox" name="documents" value="${document.id}"> ${document.nom}<br>
        </c:forEach>
    </div><br>

    <input type="submit" value="Envoyer la demande">

</form>

<script>
function updateDocuments() {
    const typeId = document.getElementById('typeVisa').value;
    const categorieId = document.getElementById('categorieVisa').value;

    let url = '';

    // 1️⃣ seulement type
    if (typeId && !categorieId) {
        url = '/api/documents/type/' + typeId;
    }
    // 2️⃣ seulement catégorie
    else if (!typeId && categorieId) {
        url = '/api/documents/categorie/' + categorieId;
    }
    // 3️⃣ les deux
    else if (typeId && categorieId) {
        url = '/api/documents/' + typeId + '/' + categorieId;
    }
    // rien sélectionné
    else {
        document.getElementById('documentsContainer').innerHTML = '';
        return;
    }

    fetch(url)
        .then(response => response.json())
        .then(documents => {
            let html = '';
            documents.forEach(doc => {
                html += '<input type="checkbox" name="documents" value="' + doc.id + '"> ' + doc.nom + '<br>';
            });
            document.getElementById('documentsContainer').innerHTML = html;
        })
        .catch(error => console.error('Erreur:', error));
}
</script>

</body>
</html>
