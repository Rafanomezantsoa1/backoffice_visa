<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Duplicatas</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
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
            border-bottom: 3px solid #ff6b6b;
            padding-bottom: 10px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .stats {
            background-color: #ff6b6b;
            color: white;
            padding: 10px 15px;
            border-radius: 5px;
            font-weight: bold;
        }
        .navigation {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .nav-link {
            display: inline-block;
            padding: 10px 15px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .nav-link:hover {
            background-color: #5a6268;
        }
        .nav-link.active {
            background-color: #ff6b6b;
        }
        .btn-create {
            display: inline-block;
            padding: 10px 15px;
            background-color: #ff6b6b;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }
        .btn-create:hover {
            background-color: #ff5252;
        }
        .success-message {
            padding: 15px;
            margin-bottom: 20px;
            background-color: #d4edda;
            color: #155724;
            border-radius: 5px;
            border: 1px solid #c3e6cb;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th {
            background-color: #ff6b6b;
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
            background-color: #ff6b6b;
            color: white;
            border-radius: 3px;
        }
        .action-btn:hover {
            background-color: #ff5252;
        }
        .badge {
            display: inline-block;
            padding: 4px 8px;
            background-color: #fff3cd;
            color: #856404;
            border-radius: 3px;
            font-size: 12px;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Navigation -->
    <div class="navigation">
        <a href="/" class="nav-link">← Retour au formulaire</a>
        <a href="/demandes/liste" class="nav-link">📋 Demandes</a>
        <a href="/visas/liste" class="nav-link">✅ Visas</a>
        <a href="/duplicatas/liste" class="nav-link active">📋 Duplicatas</a>
    </div>

    <!-- Header -->
    <div class="header">
        <h1>📋 Liste des Duplicatas</h1>
        <div class="stats">
            Total: <c:out value="${total}" /> duplicata(s)
        </div>
    </div>

    <!-- Bouton Créer -->
    <div style="margin-bottom: 20px;">
        <a href="/duplicatas/creer" class="btn-create">➕ Créer un Duplicata</a>
    </div>

    <!-- Message de succès -->
    <c:if test="${not empty param.success}">
        <div class="success-message">
            ✅ Duplicata créé avec succès !
        </div>
    </c:if>

    <!-- Liste des duplicatas -->
    <c:choose>
        <c:when test="${empty duplicatas}">
            <div class="empty-message">
                📭 Aucun duplicata pour le moment
            </div>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Numéro Passeport</th>
                        <th>Demandeur</th>
                        <th>Numéro Visa</th>
                        <th>Cause</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="duplicata" items="${duplicatas}">
                        <tr>
                            <td>#${duplicata.id}</td>
                            <td>
                                <span class="badge">${duplicata.passeportDemandeur.numeroPasseport}</span>
                            </td>
                            <td>
                                ${duplicata.passeportDemandeur.demandeur.nom}
                                ${duplicata.passeportDemandeur.demandeur.prenom}
                            </td>
                            <td>#${duplicata.visa.id}</td>
                            <td>${duplicata.cause}</td>
                            <td class="actions">
                                <a href="/duplicatas/detail/${duplicata.id}" class="action-btn">👁️ Voir</a>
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
