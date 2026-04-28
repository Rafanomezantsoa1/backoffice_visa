<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Créer un Duplicata</title>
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
            max-width: 600px;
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
            font-size: 24px;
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
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }
        input[type="text"],
        textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            font-family: Arial, sans-serif;
        }
        input[type="text"]:focus,
        textarea:focus {
            outline: none;
            border-color: #ff6b6b;
            box-shadow: 0 0 5px rgba(255, 107, 107, 0.3);
        }
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        .error-message {
            color: #d32f2f;
            margin: 15px 0;
            padding: 15px;
            border: 1px solid #d32f2f;
            background-color: #ffebee;
            border-radius: 5px;
        }
        .info-box {
            background-color: #e3f2fd;
            border-left: 4px solid #2196f3;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
            color: #1565c0;
        }
        .info-box p {
            margin: 5px 0;
            font-size: 14px;
        }
        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 30px;
            justify-content: center;
        }
        button {
            padding: 12px 30px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-submit {
            background-color: #ff6b6b;
            color: white;
        }
        .btn-submit:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
        }
        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1>📋 Créer un Duplicata</h1>
        <a href="/duplicatas/liste" class="back-link">← Retour</a>
    </div>

    <div class="content">        <!-- Information -->
        <div class="info-box">
            <p><strong>ℹ️ Information:</strong></p>
            <p>Remplissez ce formulaire pour créer un duplicata de visa.</p>
            <p>Le système vérifiera automatiquement :</p>
            <ul style="margin-left: 20px; margin-top: 8px;">
                <li>✓ Que le passeport existe</li>
                <li>✓ Qu'un visa est associé au passeport</li>
                <li>✓ Que le visa n'a pas expiré</li>
            </ul>
        </div>

        <!-- Messages d'erreur détaillés -->
        <c:if test="${not empty error}">
            <div class="error-message">
                ${error}
            </div>
        </c:if>

        <!-- Formulaire -->
        <form action="/duplicatas/creer" method="post">
            <div class="form-group">
                <label for="numeroPasseport">Numéro de Passeport *</label>
                <input type="text" 
                       id="numeroPasseport" 
                       name="numeroPasseport" 
                       value="${numeroPasseport}" 
                       placeholder="Ex: AB123456" 
                       required>
            </div>

            <div class="form-group">
                <label for="cause">Cause du Duplicata *</label>
                <textarea id="cause" 
                          name="cause" 
                          placeholder="Décrivez la raison de la demande de duplicata (perte, vol, détérioration, etc.)"
                          required>${cause}</textarea>
            </div>

            <!-- Boutons -->
            <div class="buttons">
                <button type="submit" class="btn-submit">✅ Créer le Duplicata</button>
                <button type="button" class="btn-cancel" onclick="window.location.href='/duplicatas/liste'">❌ Annuler</button>
            </div>
        </form>
    </div>
</div>

</body>
</html>
