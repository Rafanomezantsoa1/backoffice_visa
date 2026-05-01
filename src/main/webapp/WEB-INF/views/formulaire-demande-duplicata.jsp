<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demande de Duplicata de Visa</title>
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
            <h1> Demande de Duplicata de Visa</h1>
            <p>Remplissez le formulaire pour demander un duplicata de visa</p>
        </div>

        <div class="content">
            <!-- Affichage des erreurs -->
            <c:if test="${not empty errors}">
                <div class="alert alert-danger">
                    <div class="alert-icon"></div>
                    <div class="alert-content">
                        <strong>Erreurs de validation:</strong>
                        <c:forEach var="error" items="${errors}">
                            <div> ${error}</div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>

            <!-- Message de succès -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">
                    <div class="alert-icon"></div>
                    <div class="alert-content">${successMessage}</div>
                </div>
            </c:if>

            <form action="saveDemandeDuplicata" method="post" class="form">

                <!-- Motif Duplicata -->
                <div class="card">
                    <div class="card-header">
                        <h2> Motif de la Demande</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-group">
                            <label for="cause_duplicata" class="form-label">Raison du duplicata *</label>
                            <textarea 
                                id="cause_duplicata" 
                                name="cause_duplicata" 
                                class="form-control" 
                                required
                                rows="4"
                                placeholder="Décrivez la raison de votre demande de duplicata..."
                            ></textarea>
                        </div>

                        <div class="form-group">
                            <label for="date_demande" class="form-label">Date de Demande *</label>
                            <input 
                                type="date" 
                                id="date_demande" 
                                name="date_demande" 
                                class="form-control" 
                                required
                            >
                        </div>
                    </div>
                </div>

                <!-- Informations Personnelles -->
                <div class="card">
                    <div class="card-header">
                        <h2> Informations Personnelles</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="nom" class="form-label">Nom *</label>
                                <input type="text" id="nom" name="nom" class="form-control" required>
                            </div>
                            <div class="form-group">
                                <label for="prenom" class="form-label">Prénom *</label>
                                <input type="text" id="prenom" name="prenom" class="form-control" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="date_naissance" class="form-label">Date de Naissance</label>
                                <input type="date" id="date_naissance" name="date_naissance" class="form-control">
                            </div>
                            <div class="form-group">
                                <label for="sexe" class="form-label">Sexe</label>
                                <select id="sexe" name="sexe" class="form-control">
                                    <option value="">---</option>
                                    <option value="Homme">Homme</option>
                                    <option value="Femme">Femme</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="telephone" class="form-label">Téléphone</label>
                                <input type="text" id="telephone" name="telephone" class="form-control">
                            </div>
                            <div class="form-group">
                                <label for="email" class="form-label">Email *</label>
                                <input type="email" id="email" name="email" class="form-control" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="adresse_mada" class="form-label">Adresse Madagascar</label>
                            <input type="text" id="adresse_mada" name="adresse_mada" class="form-control">
                        </div>
                    </div>
                </div>

                <!-- Nationalités -->
                <div class="card">
                    <div class="card-header">
                        <h2> Nationalités</h2>
                    </div>
                    <div class="card-body">
                        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 10px;">
                            <c:forEach var="nat" items="${nationalites}">
                                <label style="display: flex; align-items: center; cursor: pointer;">
                                    <input type="checkbox" name="nationalites" value="${nat.id}" style="margin-right: 8px;">
                                    ${nat.libelle}
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                </div>

                <!-- Passeport -->
                <div class="card">
                    <div class="card-header">
                        <h2> Informations Passeport</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="numero_passeport" class="form-label">Numéro de Passeport</label>
                                <input type="text" id="numero_passeport" name="numero_passeport" class="form-control">
                            </div>
                            <div class="form-group">
                                <label for="date_pass" class="form-label">Date de Délivrance</label>
                                <input type="date" id="date_pass" name="date_pass" class="form-control">
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Situation Familiale -->
                <div class="card">
                    <div class="card-header">
                        <h2> Situation Familiale</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-group">
                            <label for="situation_familiale" class="form-label">Situation Familiale</label>
                            <select id="situation_familiale" name="situation_familiale" class="form-control">
                                <option value="">---</option>
                                <c:forEach var="sf" items="${situationsFamiliales}">
                                    <option value="${sf.id}">${sf.situation}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- Type et Catégorie de Visa -->
                <div class="card">
                    <div class="card-header">
                        <h2> Type de Visa</h2>
                    </div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="typeVisa" class="form-label">Type de Visa *</label>
                                <select id="typeVisa" name="id_type_visa" class="form-control" required onchange="updateDocuments()">
                                    <option value="">---</option>
                                    <option value="1">Transformable</option>
                                    <option value="2">Non-transformable</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="categorieVisa" class="form-label">Catégorie *</label>
                                <select id="categorieVisa" name="categorie_visa" class="form-control" required onchange="updateDocuments()">
                                    <option value="">---</option>
                                    <option value="1">Travailleur</option>
                                    <option value="2">Investisseur</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Documents à Fournir -->
                <div class="card">
                    <div class="card-header">
                        <h2> Documents à Fournir</h2>
                    </div>
                    <div class="card-body">
                        <div id="documentsContainer">
                            <c:forEach var="doc" items="${documents}">
                                <label style="display: flex; align-items: center; cursor: pointer; margin-bottom: 8px;">
                                    <input type="checkbox" name="documents" value="${doc.id}" style="margin-right: 8px;">
                                    ${doc.nom}
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                </div>

                <!-- Boutons d'action -->
                <div class="card">
                    <div class="card-body">
                        <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                            <button type="submit" class="btn btn-success"> Soumettre Demande</button>
                            <button type="reset" class="btn btn-secondary"> Réinitialiser</button>
                            <a href="/demandes/liste" class="btn btn-secondary">← Retour à la Liste</a>
                        </div>
                    </div>
                </div>

            </form>
        </div>
    </div>

    <script src="/WEB-INF/views/js/main.js"></script>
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
                        html += '<label style="display: flex; align-items: center; cursor: pointer; margin-bottom: 8px;"><input type="checkbox" name="documents" value="' + doc.id + '" style="margin-right: 8px;"> ' + doc.nom + '</label>';
                    });
                    document.getElementById('documentsContainer').innerHTML = html;
                })
                .catch(error => console.error('Erreur:', error));
        }
    </script>

</body>
</html>
