<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demande de Visa</title>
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
                <li><a href="/">🏠 Accueil</a></li>
                <li><a href="/demandes/liste">📋 Mes Demandes</a></li>
                <li><a href="/visas/liste">✅ Visas Délivrés</a></li>
                <li><a href="/cartes-residents/liste">🎫 Cartes Résidentes</a></li>
                <li><a href="/duplicatas/liste">📋 Duplicatas</a></li>
                <li><a href="/demande-duplicata">📝 Demande Duplicata</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1>📝 Nouvelle Demande de Visa</h1>
            <p>Remplissez le formulaire ci-dessous pour soumettre votre demande</p>
        </div>

        <div class="content">
            <!-- Messages d'erreur -->
            <c:if test="${not empty errors}">
                <div class="alert alert-danger">
                    <div class="alert-icon">⚠️</div>
                    <div class="alert-content">
                        <strong>Erreurs de validation:</strong>
                        <c:forEach var="error" items="${errors}">
                            <div>❌ ${error}</div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>

            <!-- Message de succès -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">
                    <div class="alert-icon">✅</div>
                    <div class="alert-content">
                        <strong>Succès!</strong>
                        <p>${successMessage}</p>
                    </div>
                </div>
            </c:if>

            <!-- Formulaire -->
            <form action="saveDemande" method="post" class="form-container">
                <!-- Section 1: Informations de la Demande -->
                <div class="card">
                    <div class="card-header">📅 Informations de la Demande</div>
                    <div class="card-body">
                        <div class="form-group">
                            <label for="date_demande">Date de la Demande *</label>
                            <input type="date" id="date_demande" name="date_demande" class="form-control" required>
                        </div>
                    </div>
                </div>

                <!-- Section 2: Informations Personnelles -->
                <div class="card">
                    <div class="card-header">👤 Informations Personnelles</div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="nom">Nom *</label>
                                <input type="text" id="nom" name="nom" class="form-control" required>
                            </div>
                            <div class="form-group">
                                <label for="prenom">Prénom *</label>
                                <input type="text" id="prenom" name="prenom" class="form-control" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="date_naissance">Date de Naissance</label>
                                <input type="date" id="date_naissance" name="date_naissance" class="form-control">
                            </div>
                            <div class="form-group">
                                <label for="sexe">Sexe</label>
                                <select id="sexe" name="sexe" class="form-control">
                                    <option value="Homme">Homme</option>
                                    <option value="Femme">Femme</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="telephone">Téléphone</label>
                                <input type="tel" id="telephone" name="telephone" class="form-control" placeholder="+261...">
                            </div>
                            <div class="form-group">
                                <label for="email">Email</label>
                                <input type="email" id="email" name="email" class="form-control">
                            </div>
                        </div>

                        <div class="form-group form-row full">
                            <label for="adresse_mada">Adresse à Madagascar</label>
                            <input type="text" id="adresse_mada" name="adresse_mada" class="form-control">
                        </div>
                    </div>
                </div>

                <!-- Section 3: Nationalités -->
                <div class="card">
                    <div class="card-header">🌍 Nationalités</div>
                    <div class="card-body">
                        <div class="grid">
                            <label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;">
                                <input type="checkbox" name="nationalites" value="1"> Malagasy
                            </label>
                            <label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;">
                                <input type="checkbox" name="nationalites" value="2"> Française
                            </label>
                            <label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;">
                                <input type="checkbox" name="nationalites" value="3"> Autre
                            </label>
                        </div>
                    </div>
                </div>

                <!-- Section 4: Passeport -->
                <div class="card">
                    <div class="card-header">📖 Passeport</div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="numero_passeport">Numéro de Passeport</label>
                                <input type="text" id="numero_passeport" name="numero_passeport" class="form-control">
                            </div>
                            <div class="form-group">
                                <label for="date_pass">Date de Délivrance</label>
                                <input type="date" id="date_pass" name="date_pass" class="form-control">
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Section 5: Situation Familiale -->
                <div class="card">
                    <div class="card-header">👨‍👩‍👧‍👦 Situation Familiale</div>
                    <div class="card-body">
                        <div class="form-group">
                            <label for="situation_familiale">Situation *</label>
                            <select id="situation_familiale" name="situation_familiale" class="form-control" required>
                                <option value="">-- Sélectionnez --</option>
                                <option value="1">Célibataire</option>
                                <option value="2">Marié(e)</option>
                                <option value="3">Divorcé(e)</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- Section 6: Type de Visa -->
                <div class="card">
                    <div class="card-header">🎫 Type de Visa</div>
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="typeVisa">Type *</label>
                                <select id="typeVisa" name="id_type_visa" class="form-control" onchange="updateDocuments()" required>
                                    <option value="">-- Sélectionnez --</option>
                                    <option value="1">Transformable</option>
                                    <option value="2">Non-transformable</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="categorieVisa">Catégorie *</label>
                                <select id="categorieVisa" name="categorie_visa" class="form-control" onchange="updateDocuments()" required>
                                    <option value="">-- Sélectionnez --</option>
                                    <option value="1">Travailleur</option>
                                    <option value="2">Investisseur</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Section 7: Documents -->
                <div class="card">
                    <div class="card-header">📄 Documents à Fournir</div>
                    <div class="card-body">
                        <div id="documentsContainer" class="grid">
                            <c:forEach var="document" items="${documentsCat}">
                                <label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;">
                                    <input type="checkbox" name="documents" value="${document.id}"> ${document.nom}
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                </div>

                <!-- Boutons d'action -->
                <div class="flex mt-4" style="gap: 1rem; justify-content: center;">
                    <button type="submit" class="btn btn-primary btn-lg">✅ Envoyer la Demande</button>
                    <button type="reset" class="btn btn-secondary btn-lg">🔄 Réinitialiser</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <p>&copy; 2024-2026 Système de Gestion de Demandes de Visa. Tous droits réservés.</p>
    </footer>

    <script src="/WEB-INF/views/js/main.js"></script>
    <script>
        function updateDocuments() {
            const typeId = document.getElementById('typeVisa').value;
            const categorieId = document.getElementById('categorieVisa').value;
            let url = '';

            if (typeId && !categorieId) {
                url = '/api/documents/type/' + typeId;
            } else if (!typeId && categorieId) {
                url = '/api/documents/categorie/' + categorieId;
            } else if (typeId && categorieId) {
                url = '/api/documents/' + typeId + '/' + categorieId;
            } else {
                document.getElementById('documentsContainer').innerHTML = '';
                return;
            }

            fetch(url)
                .then(response => response.json())
                .then(documents => {
                    let html = '';
                    documents.forEach(doc => {
                        html += '<label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;"><input type="checkbox" name="documents" value="' + doc.id + '"> ' + doc.nom + '</label>';
                    });
                    document.getElementById('documentsContainer').innerHTML = html;
                })
                .catch(error => console.error('Erreur:', error));
        }
    </script>
</body>
</html>
