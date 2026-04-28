<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails de la Demande de Visa</title>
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
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            border-bottom: 3px solid #667eea;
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
            border-left: 4px solid #667eea;
        }
        .info-label {
            font-weight: 600;
            color: #667eea;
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
        .status-badge {
            display: inline-block;
            padding: 8px 16px;
            background-color: #d4edda;
            color: #155724;
            border-radius: 20px;
            font-weight: 600;
            font-size: 12px;
        }
        .documents-list {
            list-style: none;
        }
        .documents-list li {
            padding: 12px;
            background-color: #f8f9fa;
            border-left: 4px solid #28a745;
            margin-bottom: 8px;
            border-radius: 4px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .documents-list li:before {
            content: "✓";
            color: #28a745;
            font-weight: bold;
            font-size: 18px;
        }
        .empty-documents {
            padding: 20px;
            text-align: center;
            color: #999;
            background-color: #f8f9fa;
            border-radius: 8px;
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
        .btn-primary {
            background-color: #667eea;
            color: white;
        }
        .btn-primary:hover {
            background-color: #5568d3;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }
        .btn-success {
            background-color: #28a745;
            color: white;
        }
        .btn-success:hover {
            background-color: #218838;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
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
        @media (max-width: 768px) {
            .detail-row {
                grid-template-columns: 1fr;
            }
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            .info-grid {
                grid-template-columns: 1fr;
            }
        }
        .icon {
            font-size: 20px;
        }
        .divider {
            border-bottom: 1px solid #e9ecef;
            margin: 20px 0;
        }
    </style>
</head>
<body>

<div class="container">
    <!-- En-tête -->
    <div class="header">
        <h1>📋 Détails de la Demande</h1>
        <a href="/demandes/liste" class="back-link">← Retour à la liste</a>
    </div>

    <div class="content">

        <!-- Section 1: Informations du Dossier -->
        <div class="section">
            <div class="section-title">
                <span class="icon">📁</span>
                Informations du Dossier
            </div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Numéro de Dossier</div>
                    <div class="info-value">#${demande.id}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Statut</div>
                    <div class="info-value">
                        <span class="status-badge">${demande.statut.nom}</span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Type de Visa</div>
                    <div class="info-value">${demande.typeVisa.nom}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Catégorie</div>
                    <div class="info-value">${demande.categorieVisa.nom}</div>
                </div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- Section 2: Informations Personnelles -->
        <div class="section">
            <div class="section-title">
                <span class="icon">👤</span>
                Informations Personnelles
            </div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Nom</div>
                    <div class="info-value">${demande.passeportDemandeur.demandeur.nom}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Prénom</div>
                    <div class="info-value">${demande.passeportDemandeur.demandeur.prenom}</div>
                </div>                <div class="info-item">
                    <div class="info-label">Date de Naissance</div>
                    <div class="info-value">
                        ${demande.passeportDemandeur.demandeur.dateNaissance}
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Sexe</div>
                    <div class="info-value">${demande.passeportDemandeur.demandeur.sexe}</div>
                </div>                <div class="info-item">
                    <div class="info-label">Nationalité</div>
                    <div class="info-value">
                        <c:if test="${not empty demande.passeportDemandeur.demandeur.nationalites}">
                            <c:forEach var="nat" items="${demande.passeportDemandeur.demandeur.nationalites}" varStatus="status">
                                ${nat.nationalite.libelle}<c:if test="${!status.last}">, </c:if>
                            </c:forEach>
                        </c:if>
                        <c:if test="${empty demande.passeportDemandeur.demandeur.nationalites}">
                            Non disponible
                        </c:if>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Situation Familiale</div>
                    <div class="info-value">
                        <c:if test="${not empty demande.passeportDemandeur.demandeur.situationsFamiliales}">
                            <c:forEach var="sit" items="${demande.passeportDemandeur.demandeur.situationsFamiliales}" varStatus="status">
                                ${sit.situationFamiliale.situation}<c:if test="${!status.last}">, </c:if>
                            </c:forEach>
                        </c:if>
                        <c:if test="${empty demande.passeportDemandeur.demandeur.situationsFamiliales}">
                            Non disponible
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <div class="divider"></div>

        <!-- Section 3: Coordonnées -->
        <div class="section">
            <div class="section-title">
                <span class="icon">📞</span>
                Coordonnées de Contact
            </div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Téléphone</div>
                    <div class="info-value">${demande.passeportDemandeur.demandeur.telephone}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Email</div>
                    <div class="info-value">${demande.passeportDemandeur.demandeur.email}</div>
                </div>
            </div>
            <div class="detail-row full">
                <div class="info-item">
                    <div class="info-label">Adresse Madagascar</div>
                    <div class="info-value">${demande.passeportDemandeur.demandeur.adresseMada}</div>
                </div>
            </div>
        </div>

        <div class="divider"></div>        <!-- Section 4: Informations Passeport -->
        <div class="section">
            <div class="section-title">
                <span class="icon">🛂</span>
                Informations Passeport
            </div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Numéro de Passeport</div>
                    <div class="info-value">${demande.passeportDemandeur.numeroPasseport}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Date du Passeport</div>
                    <div class="info-value">
                        <c:if test="${not empty demande.passeportDemandeur.datePass}">
                            ${demande.passeportDemandeur.datePass}
                        </c:if>
                        <c:if test="${empty demande.passeportDemandeur.datePass}">
                            Non disponible
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <div class="divider"></div>        <!-- Section 5: Documents Fournis -->
        <div class="section">
            <div class="section-title">
                <span class="icon">📄</span>
                Documents Fournis
            </div>
            <c:choose>
                <c:when test="${empty documentsFournis}">
                    <div class="empty-documents">
                        📭 Aucun document fourni pour cette demande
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
        </div>        <!-- Actions -->
        <div class="actions">
            <form action="/demandes/valider/${demande.id}" method="post" style="display: inline;">
                <button type="submit" class="btn btn-success">✅ Valider cette demande</button>
            </form>
            <a href="/demandes/modifier/${demande.id}" class="btn btn-primary">✏️ Modifier cette demande</a>
            <a href="/demandes/liste" class="btn btn-secondary">← Retour à la liste</a>
        </div>

    </div>

</div>

</body>
</html>
