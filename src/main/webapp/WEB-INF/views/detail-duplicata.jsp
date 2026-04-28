<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du Duplicata</title>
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
            max-width: 900px;
            margin: 0 auto;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #ff6b6b 0%, #ff5252 100%);
            color: white;
            padding: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            font-size: 28px;
            font-weight: 600;
        }
        .back-link {
            display: inline-block;
            padding: 10px 20px;
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.3s;
            font-size: 14px;
        }
        .back-link:hover {
            background-color: rgba(255, 255, 255, 0.3);
        }
        .content {
            padding: 30px;
        }
        .section {
            margin-bottom: 30px;
        }
        .section-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            border-bottom: 3px solid #ff6b6b;
            padding-bottom: 10px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        .info-item {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            border-left: 4px solid #ff6b6b;
        }
        .info-label {
            font-weight: 600;
            color: #ff6b6b;
            font-size: 12px;
            text-transform: uppercase;
            margin-bottom: 8px;
            letter-spacing: 0.5px;
        }
        .info-value {
            font-size: 16px;
            color: #333;
            word-break: break-word;
        }
        .detail-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        .detail-row.full {
            grid-template-columns: 1fr;
        }
        .divider {
            border-bottom: 1px solid #e9ecef;
            margin: 20px 0;
        }
        .badge {
            display: inline-block;
            padding: 6px 12px;
            background-color: #fff3cd;
            color: #856404;
            border-radius: 3px;
            font-weight: bold;
            font-size: 14px;
        }
        .actions {
            display: flex;
            gap: 10px;
            margin-top: 30px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }
        .icon {
            font-size: 20px;
        }
    </style>
</head>
<body>

<div class="container">
    <!-- En-tête -->
    <div class="header">
        <h1>📋 Détails du Duplicata</h1>
        <a href="/duplicatas/liste" class="back-link">← Retour</a>
    </div>

    <div class="content">

        <!-- Section 1: Informations du Duplicata -->
        <div class="section">
            <div class="section-title">
                <span class="icon">📋</span>
                Informations du Duplicata
            </div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">ID Duplicata</div>
                    <div class="info-value">#${duplicata.id}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">ID Visa Associé</div>
                    <div class="info-value">#${duplicata.visa.id}</div>
                </div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- Section 2: Informations Passeport -->
        <div class="section">
            <div class="section-title">
                <span class="icon">🛂</span>
                Informations Passeport
            </div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Numéro de Passeport</div>
                    <div class="info-value">
                        <span class="badge">${duplicata.passeportDemandeur.numeroPasseport}</span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">ID Passeport</div>
                    <div class="info-value">#${duplicata.passeportDemandeur.id}</div>
                </div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- Section 3: Informations Demandeur -->
        <div class="section">
            <div class="section-title">
                <span class="icon">👤</span>
                Informations du Demandeur
            </div>
            <div class="info-grid">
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

        <div class="divider"></div>

        <!-- Section 4: Cause du Duplicata -->
        <div class="section">
            <div class="section-title">
                <span class="icon">📝</span>
                Cause du Duplicata
            </div>
            <div class="detail-row full">
                <div class="info-item">
                    <div class="info-label">Raison</div>
                    <div class="info-value" style="line-height: 1.6;">
                        ${duplicata.cause}
                    </div>
                </div>
            </div>
        </div>

        <!-- Actions -->
        <div class="actions">
            <a href="/duplicatas/liste" class="btn btn-secondary">← Retour à la liste</a>
        </div>

    </div>

</div>

</body>
</html>
