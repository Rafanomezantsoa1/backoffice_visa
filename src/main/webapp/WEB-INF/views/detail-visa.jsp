<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du Visa</title>

    <link rel="stylesheet" href="../css/style.css">

    <style>
        .content {
            padding: 30px;
        }

        .section-title {
            font-size: 18px;
            font-weight: 600;
            margin: 20px 0 15px;
            color: #1e3a8a;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 15px;
        }

        .info-item {
            background: #f4f7ff;
            padding: 12px;
            border-left: 4px solid #2563eb;
            border-radius: 6px;
        }

        .info-label {
            font-size: 11px;
            font-weight: bold;
            color: #2563eb;
            text-transform: uppercase;
            margin-bottom: 5px;
        }

        .info-value {
            font-size: 14px;
            color: #111;
        }

        .status-badge {
            padding: 5px 10px;
            background: #dbeafe;
            color: #1e3a8a;
            border-radius: 5px;
            font-size: 12px;
        }

        .divider {
            margin: 25px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .documents-list {
            list-style: none;
            padding: 0;
        }

        .documents-list li {
            background: #f8fafc;
            padding: 10px;
            margin-bottom: 6px;
            border-left: 4px solid #22c55e;
            border-radius: 5px;
        }

        .empty-documents {
            text-align: center;
            padding: 15px;
            color: #777;
            background: #f8fafc;
            border-radius: 6px;
        }

        .actions {
            margin-top: 30px;
            display: flex;
            gap: 10px;
        }

        .btn {
            padding: 10px 15px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 14px;
        }

        .btn-primary {
            background: #2563eb;
            color: white;
        }

        .btn-secondary {
            background: #e5e7eb;
            color: #111;
        }
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->
<nav class="navbar">
    <div class="navbar-container">
        <div class="navbar-brand">Visa Management System</div>
        <ul class="navbar-menu">
            <li><a href="/">Accueil</a></li>
            <li><a href="/demandes/liste">Mes Demandes</a></li>
            <li><a href="/visas/liste">Visas</a></li>
            <li><a href="/duplicatas/liste">Duplicatas</a></li>
        </ul>
    </div>
</nav>

<div class="container">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Détails Visa #${demande.id}</h1>
        <p>Informations complètes du dossier</p>
    </div>

    <div class="content">

        <!-- ===== VISA INFO ===== -->
        <div class="section-title">Informations du Visa</div>

        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">ID Dossier</div>
                <div class="info-value">#${demande.id}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Statut</div>
                <div class="info-value">
                    <span class="status-badge">${demande.statut.nom}</span>
                </div>
            </div>

            <div class="info-item">
                <div class="info-label">Type</div>
                <div class="info-value">${demande.typeVisa.nom}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Catégorie</div>
                <div class="info-value">${demande.categorieVisa.nom}</div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- ===== DEMANDEUR ===== -->
        <div class="section-title">Informations Personnelles</div>

        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">Nom</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.nom}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Prénom</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.prenom}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Date Naissance</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.dateNaissance}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Sexe</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.sexe}</div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- ===== CONTACT ===== -->
        <div class="section-title">Contact</div>

        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">Téléphone</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.telephone}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Email</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.email}</div>
            </div>

            <div class="info-item">
                <div class="info-label">Adresse</div>
                <div class="info-value">${demande.passeportDemandeur.demandeur.adresseMada}</div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- ===== PASSEPORT ===== -->
        <div class="section-title">Passeport</div>

        <div class="info-grid">
            <div class="info-item">
                <div class="info-label">Numéro</div>
                <div class="info-value"><strong>${demande.passeportDemandeur.numeroPasseport}</strong></div>
            </div>

            <div class="info-item">
                <div class="info-label">Date</div>
                <div class="info-value">${demande.passeportDemandeur.datePass}</div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- ===== DOCUMENTS ===== -->
        <div class="section-title">Documents</div>

        <c:choose>
            <c:when test="${empty documentsFournis}">
                <div class="empty-documents">
                    Aucun document fourni
                </div>
            </c:when>
            <c:otherwise>
                <ul class="documents-list">
                    <c:forEach var="doc" items="${documentsFournis}">
                        <li>${doc.nom}</li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>

        <!-- ===== ACTIONS ===== -->
        <div class="actions">
            <a href="/visas/liste" class="btn btn-secondary">Retour</a>
            <a href="/demandes/detail/${demande.id}" class="btn btn-primary">Voir demande</a>
        </div>

    </div>
</div>

</body>
</html>