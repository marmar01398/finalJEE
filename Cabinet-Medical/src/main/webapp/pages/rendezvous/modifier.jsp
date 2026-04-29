<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Rendez-vous — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">
    <div class="page-header">
        <h1>
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
                <path d="M4 20h4l11-11-4-4L4 16v4z" stroke="var(--amber)" stroke-width="1.8" stroke-linejoin="round"/>
            </svg>
            Replanifier le rendez-vous
            <small>Édition</small>
        </h1>
        <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                <path d="M15 18l-6-6 6-6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
            Retour
        </a>
    </div>

    <div class="form-card">
        <div class="form-intro">
            <h3>Détails du rendez-vous</h3>
            <p>Vérifiez les informations puis choisissez un nouvel horaire.</p>
        </div>

        <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:1rem;margin-bottom:1.5rem;">
            <div style="background:var(--mint-100);padding:.85rem 1rem;border-radius:12px;">
                <div style="font-size:.7rem;text-transform:uppercase;letter-spacing:.08em;color:var(--teal-600);font-weight:600;">Patient</div>
                <div style="font-weight:600;color:var(--teal-900);margin-top:.2rem;">${rdv.patient.prenom} ${rdv.patient.nom}</div>
            </div>
            <div style="background:var(--violet-soft);padding:.85rem 1rem;border-radius:12px;">
                <div style="font-size:.7rem;text-transform:uppercase;letter-spacing:.08em;color:var(--violet);font-weight:600;">Médecin</div>
                <div style="font-weight:600;color:var(--teal-900);margin-top:.2rem;">Dr. ${rdv.medecin.prenom} ${rdv.medecin.nom}</div>
            </div>
            <div style="background:var(--amber-soft);padding:.85rem 1rem;border-radius:12px;">
                <div style="font-size:.7rem;text-transform:uppercase;letter-spacing:.08em;color:var(--amber);font-weight:600;">Horaire actuel</div>
                <div style="font-family:'JetBrains Mono',monospace;font-size:.85rem;color:var(--teal-900);margin-top:.2rem;">${rdv.dateRendezVous}</div>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/rendezvous/modifier" method="post">
            <input type="hidden" name="id" value="${rdv.id}">

            <div class="form-group">
                <label for="dateRendezVous">Nouvelle date et heure <span class="req">*</span></label>
                <input type="datetime-local" id="dateRendezVous" name="dateRendezVous" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-warning">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M5 13l4 4L19 7" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                    Enregistrer le nouvel horaire
                </button>
                <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>

        <div class="alert alert-info" style="margin-top:1.5rem;">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                <path d="M3 11l18-7-7 18-2-8-9-3z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>
            </svg>
            <span>Une notification RMI sera envoyée automatiquement au patient.</span>
        </div>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
