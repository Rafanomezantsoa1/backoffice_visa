<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Demandes de Visa</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            border-bottom: 3px solid #007bff;
            padding-bottom: 10px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .stats {
            background-color: #007bff;
            color: white;
            padding: 10px 15px;
            border-radius: 5px;
            font-weight: bold;
        }
        .btn {
            display: inline-block;
            padding: 10px 15px;
            margin: 5px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            font-size: 14px;
        }
        .btn:hover {
            background-color: #218838;
        }
        .btn-secondary {
            background-color: #6c757d;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th {
            background-color: #007bff;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background-color: #f9f9f9;
        }
        .statut-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
            font-size: 12px;
        }
        .statut-1 {
            background-color: #d4edda;
            color: #155724;
        }
        .empty-message {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 16px;
        }
        .actions {
            text-align: center;
        }
        .action-btn {
            padding: 6px 12px;
            margin: 0 5px;
            font-size: 12px;
            text-decoration: none;
            background-color: #007bff;
            color: white;
            border-radius: 3px;
        }
        .action-btn:hover {
            background-color: #0056b3;
        }
        .navigation {
            margin-bottom: 20px;
        }
        .nav-link {
            display: inline-block;
            padding: 10px 15px;
            margin-right: 10px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .nav-link:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>

<div class="container">    <!-- Navigation -->
    <div class="navigation">
        <a href="/" class="nav-link">← Retour au formulaire</a>
        <a href="/demandes/liste" class="nav-link">📋 Mes Demandes</a>
        <a href="/visas/liste" class="nav-link">✅ Visas Délivrés</a>
    </div>

    <!-- Header -->
    <div class="header">
        <h1>📄 Liste des Demandes de Visa</h1>
        <div class="stats">
            Total: <c:out value="${total}" /> demande(s)
        </div>
    </div>

    <!-- Liste des demandes -->
    <c:choose>
        <c:when test="${empty demandes}">
            <div class="empty-message">
                ✉️ Aucune demande trouvée avec le statut "Dossier créé"
            </div>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Demandeur</th>
                        <th>Type de Visa</th>
                        <th>Catégorie</th>
                        <th>Statut</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="demande" items="${demandes}">
                        <tr>
                            <td><c:out value="${demande.id}" /></td>
                            <td>
                                <c:out value="${demande.passeportDemandeur.demandeur.nom}" />
                                <c:out value="${demande.passeportDemandeur.demandeur.prenom}" />
                            </td>
                            <td>
                                <c:out value="${demande.typeVisa.nom}" />
                            </td>
                            <td>
                                <c:out value="${demande.categorieVisa.nom}" />
                            </td>
                            <td>
                                <span class="statut-badge statut-1">
                                    <c:out value="${demande.statut.nom}" />
                                </span>
                            </td>                            <td class="actions">
                                <a href="/demandes/detail/${demande.id}" class="action-btn">👁️ Voir</a>
                                <a href="/demandes/modifier/${demande.id}" class="action-btn">✏️ Modifier</a>
                                <a href="/demandes/valider/${demande.id}" class="action-btn" style="background-color: #28a745;">✅ Valider</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

</div>

</body>
</html>
