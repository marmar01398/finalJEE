<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nouveau Rendez-vous — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
                <circle cx="12" cy="12" r="9" stroke="var(--coral)" stroke-width="1.8"/>
                <path d="M12 8v8M8 12h8" stroke="var(--coral)" stroke-width="2.2" stroke-linecap="round"/>
            </svg>
            Nouveau rendez-vous
            <small>Réservation</small>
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
            <h3>Planifier une consultation</h3>
            <p>Sélectionnez un patient, un praticien, et choisissez un créneau. Le patient sera notifié en temps réel via RMI.</p>
        </div>

        <form action="${pageContext.request.contextPath}/rendezvous/creer" method="post">

            <div class="form-row">
                <div class="form-group">
                    <label for="patientId">Patient <span class="req">*</span></label>
                    <select id="patientId" name="patientId" required>
                        <option value="">— Sélectionner un patient —</option>
                        <c:forEach var="p" items="${patients}">
                            <option value="${p.id}">${p.prenom} ${p.nom} (${p.email})</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="medecinId">Médecin <span class="req">*</span></label>
                    <select id="medecinId" name="medecinId" required>
                        <option value="">— Sélectionner un médecin —</option>
                        <c:forEach var="m" items="${medecins}">
                            <option value="${m.id}">Dr. ${m.prenom} ${m.nom} — ${m.specialite}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="dateRendezVous">Date et heure <span class="req">*</span></label>
                <input type="datetime-local" id="dateRendezVous" name="dateRendezVous" required>
            </div>

            <div class="form-group">
                <label for="motif">Motif de consultation</label>
                <textarea id="motif" name="motif" placeholder="Décrivez brièvement le motif de la consultation…"></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-success">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M5 13l4 4L19 7" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                    Créer le rendez-vous
                </button>
                <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>

    <div class="alert alert-info" style="margin-top:1.5rem;">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
            <circle cx="12" cy="12" r="9" stroke="currentColor" stroke-width="1.8"/>
            <path d="M12 8v5M12 16v.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
        </svg>
        <div>
            <strong>Notification temps-réel.</strong>
            Une notification RMI sera automatiquement envoyée au patient si celui-ci est connecté à l'application cliente.
        </div>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
