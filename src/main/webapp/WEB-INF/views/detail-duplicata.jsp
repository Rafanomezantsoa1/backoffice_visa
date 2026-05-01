<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du Duplicata</title>
    <link rel="stylesheet" href="../css/style.css">

    <style>
        body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f7fb;
    color: #333;
}

/* NAVBAR */
.navbar {
    background: #1e3a8a;
    padding: 15px 20px;
    color: white;
}

.navbar-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.navbar-menu {
    list-style: none;
    display: flex;
    gap: 15px;
}

.navbar-menu a {
    color: white;
    text-decoration: none;
    font-size: 14px;
}

.navbar-menu a:hover {
    text-decoration: underline;
}

/* CONTAINER */
.container {
    max-width: 1100px;
    margin: auto;
    padding: 20px;
}

/* HEADER */
.page-header {
    margin-bottom: 20px;
}

.page-header h1 {
    margin: 0;
    color: #1e3a8a;
}

.page-header p {
    color: #666;
}

/* CARD */
.card {
    background: white;
    border-radius: 8px;
    padding: 20px;
    margin-bottom: 20px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.08);
}

.card-header h2 {
    margin: 0 0 15px 0;
    color: #1e3a8a;
    font-size: 18px;
}

/* INFO GRID */
.info-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 15px;
}

.info-item {
    background: #f0f6ff;
    padding: 12px;
    border-left: 4px solid #3b82f6;
    border-radius: 5px;
}

.info-label {
    font-size: 12px;
    color: #2563eb;
    font-weight: bold;
    text-transform: uppercase;
    margin-bottom: 5px;
}

.info-value {
    font-size: 14px;
    color: #111;
}

/* BUTTONS */
.btn {
    padding: 10px 15px;
    border-radius: 5px;
    text-decoration: none;
    font-size: 14px;
    display: inline-block;
}

.btn-primary {
    background: #2563eb;
    color: white;
}

.btn-primary:hover {
    background: #1e40af;
}

.btn-secondary {
    background: #e5e7eb;
    color: #333;
}

.btn-secondary:hover {
    background: #d1d5db;
}

/* ACTIONS */
.actions {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

/* BADGE */
.badge {
    background: #dbeafe;
    color: #1e3a8a;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
}
    </style>
</head>

<body>

<!-- ================== NAVBAR ================== -->
<nav class="navbar">
    <div class="navbar-container">
        <div class="navbar-brand">Visa Management System</div>
        <ul class="navbar-menu">
            <li><a href="/">Accueil</a></li>
            <li><a href="/demandes/liste">Mes Demandes</a></li>
            <li><a href="/visas/liste">Visas Délivrés</a></li>
            <li><a href="/cartes-residents/liste">Cartes Résidentes</a></li>
            <li><a href="/duplicatas/liste">Duplicatas</a></li>
            <li><a href="/demande-duplicata">Demande Duplicata</a></li>
        </ul>
    </div>
</nav>

<div class="container">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Détails du Duplicata #${duplicata.id}</h1>
        <p>Consultation du duplicata</p>
    </div>

    <div class="content">

        <!-- ===== INFOS DUPLICATA ===== -->
        <div class="card">
            <div class="card-header">
                <h2>Informations du Duplicata</h2>
            </div>
            <div class="card-body info-grid">
                <div class="info-item">
                    <div class="info-label">ID</div>
                    <div class="info-value">#${duplicata.id}</div>
                </div>

                <div class="info-item">
                    <div class="info-label">Visa</div>
                    <div class="info-value">#${duplicata.visa.id}</div>
                </div>
            </div>
        </div>

        <!-- ===== PASSEPORT ===== -->
        <div class="card">
            <div class="card-header">
                <h2>Informations Passeport</h2>
            </div>
            <div class="card-body info-grid">
                <div class="info-item">
                    <div class="info-label">Numéro</div>
                    <div class="info-value">
                        <strong>${duplicata.passeportDemandeur.numeroPasseport}</strong>
                    </div>
                </div>

                <div class="info-item">
                    <div class="info-label">ID Passeport</div>
                    <div class="info-value">#${duplicata.passeportDemandeur.id}</div>
                </div>
            </div>
        </div>

        <!-- ===== DEMANDEUR ===== -->
        <div class="card">
            <div class="card-header">
                <h2>Demandeur</h2>
            </div>
            <div class="card-body info-grid">
                <div class="info-item">
                    <div class="info-label">Nom</div>
                    <div class="info-value">${duplicata.passeportDemandeur.demandeur.nom}</div>
                </div>

                <div class="info-item">
                    <div class="info-label">Prénom</div>
                    <div class="info-value">${duplicata.passeportDemandeur.demandeur.prenom}</div>
                </div>

                <div class="info-item">
                    <div class="info-label">Email</div>
                    <div class="info-value">${duplicata.passeportDemandeur.demandeur.email}</div>
                </div>

                <div class="info-item">
                    <div class="info-label">Téléphone</div>
                    <div class="info-value">${duplicata.passeportDemandeur.demandeur.telephone}</div>
                </div>
            </div>
        </div>

        <!-- ===== CAUSE ===== -->
        <div class="card">
            <div class="card-header">
                <h2>Motif du Duplicata</h2>
            </div>
            <div class="card-body">
                <div class="detail-row full">
                    <div class="info-item">
                        <div class="info-label">Raison</div>
                        <div class="info-value">
                            ${duplicata.cause}
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ===== ACTIONS ===== -->
        <div class="actions">
            <a href="/duplicatas/liste" class="btn btn-secondary">← Retour</a>
            <a href="/visas/detail/${duplicata.visa.id}" class="btn btn-primary">Voir le Visa</a>
        </div>

    </div>
</div>

<script src="/js/main.js"></script>

</body>
</html>