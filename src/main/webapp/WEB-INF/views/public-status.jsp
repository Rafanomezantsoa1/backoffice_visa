<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="fr">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Statut demande #${demande.id}</title>
    <style>
      body{font-family:Arial,sans-serif;margin:0;padding:16px;background:#f7fafc;color:#111}
      .card{max-width:640px;margin:20px auto;background:#fff;padding:16px;border-radius:8px;box-shadow:0 4px 18px rgba(0,0,0,0.06)}
      .title{font-size:18px;color:#0b4a7a;margin-bottom:8px}
      .row{display:flex;gap:12px;align-items:center;flex-wrap:wrap}
      .label{font-size:12px;color:#558;font-weight:600}
      .value{font-size:16px;color:#222}
      .qr{max-width:260px;width:100%;height:auto;border:1px solid #eee;padding:8px;border-radius:6px}
      .openbtn{display:inline-block;margin-top:12px;padding:10px 14px;background:#0b5ea8;color:#fff;border-radius:6px;text-decoration:none}
    </style>
  </head>
  <body>
    <div class="card">
      <div class="title">Statut de la demande #${demande.id}</div>
      <div class="row">
        <div>
          <div class="label">Demandeur</div>
          <div class="value">${demande.passeportDemandeur.demandeur.nom} ${demande.passeportDemandeur.demandeur.prenom}</div>
        </div>
        <div>
          <div class="label">Numéro passeport</div>
          <div class="value">${demande.passeportDemandeur.numeroPasseport}</div>
        </div>
      </div>

      <div style="margin-top:12px">
        <div class="label">Statut</div>
        <div class="value">${demande.statut.nom}</div>
      </div>

      <div style="margin-top:14px">
        <div class="label">QR code</div>
        <div>
          <img class="qr" src="/demandes/qr/${demande.id}" alt="QR code demande ${demande.id}" />
        </div>
        <a class="openbtn" href="/demandes/detail/${demande.id}">Voir le dossier complet</a>
      </div>
    </div>
  </body>
</html>
