<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails de la Demande</title>

    <link rel="stylesheet" href="../css/style.css">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            margin: 0;
        }

        .container {
            padding: 30px;
        }

        .page-header h1 {
            margin: 0;
            color: #1e3a8a;
        }

        .page-header p {
            color: #666;
        }

        /* CARDS */
        .card {
            background: white;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        .card-header {
            background: #1e3a8a;
            color: white;
            padding: 12px 18px;
            font-weight: bold;
        }

        .card-body {
            padding: 18px;
        }

        /* GRID */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 15px;
        }

        .info-item {
            background: #f8fafc;
            padding: 12px;
            border-radius: 8px;
            border-left: 4px solid #1e3a8a;
        }

        .info-label {
            font-size: 12px;
            color: #1e3a8a;
            font-weight: bold;
            text-transform: uppercase;
        }

        .info-value {
            margin-top: 5px;
            color: #333;
        }

        /* BADGE */
        .badge {
            padding: 5px 10px;
            border-radius: 20px;
            background: #dbeafe;
            color: #1e3a8a;
            font-size: 12px;
            font-weight: bold;
        }

        /* DOCUMENTS */
        .documents-list {
            list-style: none;
            padding: 0;
        }

        .documents-list li {
            background: #f1f5f9;
            padding: 10px;
            margin-bottom: 8px;
            border-left: 4px solid #1e3a8a;
            border-radius: 6px;
        }

        .empty {
            text-align: center;
            padding: 15px;
            color: #888;
            background: #f9fafb;
            border-radius: 6px;
        }

        /* ACTIONS */
        .actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 10px 15px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            font-size: 14px;
            border: none;
            cursor: pointer;
        }

        .btn-primary { background: #1e3a8a; color: white; }
        .btn-success { background: #16a34a; color: white; }
        .btn-info { background: #0ea5e9; color: white; }
        .btn-secondary { background: #64748b; color: white; }

        .btn:hover {
            opacity: 0.9;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="navbar-container">
        <div class="navbar-brand">Visa System</div>
        <ul class="navbar-menu">
            <li><a href="/">Accueil</a></li>
            <li><a href="/demandes/liste">Demandes</a></li>
            <li><a href="/visas/liste">Visas</a></li>
            <li><a href="/duplicatas/liste">Duplicatas</a></li>
        </ul>
    </div>
</nav>

<div class="container">

    <!-- HEADER -->
    <div class="page-header">
        <h1>Détails de la Demande #${demande.id}</h1>
        <p>Consultation complète du dossier</p>
    </div>

    <!-- SECTION 1 -->
    <div class="card">
        <div class="card-header">Informations du Dossier</div>
        <div class="card-body">
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">ID</div>
                    <div class="info-value">#${demande.id}</div>
                </div>

                <div class="info-item">
                    <div class="info-label">Statut</div>
                    <div class="info-value">
                        <span class="badge">${demande.statut.nom}</span>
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
        </div>
    </div>

    <!-- SECTION 2 -->
    <div class="card">
        <div class="card-header">Informations Personnelles</div>
        <div class="card-body">
            <div class="info-grid">
                <div class="info-item"><div class="info-label">Nom</div><div class="info-value">${demande.passeportDemandeur.demandeur.nom}</div></div>
                <div class="info-item"><div class="info-label">Prénom</div><div class="info-value">${demande.passeportDemandeur.demandeur.prenom}</div></div>
                <div class="info-item"><div class="info-label">Email</div><div class="info-value">${demande.passeportDemandeur.demandeur.email}</div></div>
                <div class="info-item"><div class="info-label">Téléphone</div><div class="info-value">${demande.passeportDemandeur.demandeur.telephone}</div></div>
            </div>
        </div>
    </div>

    <!-- SECTION PASSEPORT -->
    <div class="card">
        <div class="card-header">Passeport</div>
        <div class="card-body">
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Numéro</div>
                    <div class="info-value">${demande.passeportDemandeur.numeroPasseport}</div>
                </div>
            </div>
        </div>
    </div>

    <!-- DOCUMENTS -->
    <div class="card">
        <div class="card-header">Documents</div>
        <div class="card-body">

            <c:choose>
                <c:when test="${empty documentsFournis}">
                    <div class="empty">Aucun document</div>
                </c:when>
                <c:otherwise>
                    <ul class="documents-list">
                        <c:forEach var="doc" items="${documentsFournis}">
                            <li>${doc.nom}</li>
                        </c:forEach>
                    </ul>
                </c:otherwise>
            </c:choose>

        </div>
    </div>

    <!-- ACTIONS -->
    <div class="card">
        <div class="card-body actions">

            <form action="/demandes/valider/${demande.id}" method="post">
                <button class="btn btn-success">Valider</button>
            </form>

            <a class="btn btn-primary" href="/demandes/scanner/${demande.id}">Scanner</a>
            <button class="btn btn-secondary" type="button" onclick="showQrModal(${demande.id})">🔳 Voir QR</button>
            <a class="btn btn-info" href="/demandes/modifier/${demande.id}">Modifier</a>
            <a class="btn btn-secondary" href="/demandes/liste">Retour</a>

        </div>
    </div>

</div>

        <!-- QR Modal -->
        <div id="qrModal" style="display:none;">
            <div id="qrBackdrop" style="position:fixed;inset:0;background:rgba(0,0,0,0.5);z-index:9998;" onclick="hideQrModal()"></div>
            <div style="position:fixed;left:50%;top:50%;transform:translate(-50%,-50%);background:#fff;padding:16px;border-radius:8px;z-index:9999;max-width:90%;width:360px;box-shadow:0 8px 24px rgba(0,0,0,0.2)">
                <button style="float:right;border:none;background:transparent;font-size:18px;cursor:pointer" onclick="hideQrModal()">✖</button>
                <h3 style="margin:0 0 8px 0">QR code</h3>
                <div style="text-align:center">
                    <img id="qrModalImg" src="" alt="QR code" style="max-width:100%;height:auto;border:1px solid #eee;padding:6px;background:#fff;border-radius:6px" />
                </div>
                <div style="text-align:center;margin-top:8px">
                    <a id="qrModalLink" href="#" target="_blank" style="display:inline-block;padding:8px 12px;background:#0b5ea8;color:#fff;border-radius:6px;text-decoration:none">Ouvrir en grand</a>
                </div>
            </div>
        </div>

        <script>
            function showQrModal(id) {
                var src = '/demandes/qr/' + id;
                document.getElementById('qrModalImg').src = src;
                document.getElementById('qrModalLink').href = src;
                document.getElementById('qrModal').style.display = 'block';
            }
            function hideQrModal() {
                document.getElementById('qrModal').style.display = 'none';
                document.getElementById('qrModalImg').src = '';
                document.getElementById('qrModalLink').href = '#';
            }
        </script>

    </body>
    </html>