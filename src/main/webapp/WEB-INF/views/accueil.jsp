<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Demande de Visa</title>
</head>
<body>

<h2>Formulaire de demande de visa</h2>

<form action="saveVisaTransformable" method="post">

    <!-- ================= DATE DEMANDE ================= -->
    Date demande :
    <input type="date" name="date_demande"><br><br>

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

    Téléphone :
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
    </select><br><br>

    <!-- ================= VISA ================= -->
    <h3>Type de visa</h3>

    Type :
    <select name="id_type_visa">
        <option value="1">Transformable</option>
        <option value="2">Non-transformable</option>
    </select><br><br>

    Catégorie :
    <select name="id_categorie_visa">
        <option value="1">Travailleur</option>
        <option value="2">Investisseur</option>
    </select><br><br>

    <!-- ================= DOCUMENTS ================= -->
    <h3>Documents fournis</h3>

    <input type="checkbox" name="documents[]" value="1"> Photo<br>
    <input type="checkbox" name="documents[]" value="2"> Passeport<br>
    <input type="checkbox" name="documents[]" value="3"> Justificatif de domicile<br>
    <input type="checkbox" name="documents[]" value="4"> Contrat de travail<br>
    <input type="checkbox" name="documents[]" value="5"> Preuve d’investissement<br><br>

    <input type="submit" value="Envoyer la demande">

</form>

</body>
</html>