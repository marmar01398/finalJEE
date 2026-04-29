<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${titre} — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none">
                <rect x="3" y="4" width="18" height="17" rx="2" stroke="var(--amber)" stroke-width="1.8"/>
                <path d="M3 9h18M8 2v4M16 2v4" stroke="var(--amber)" stroke-width="1.8" stroke-linecap="round"/>
            </svg>
            ${titre}
            <small>Agenda</small>
        </h1>
        <div style="display:flex;gap:.5rem;flex-wrap:wrap;">
            <a href="${pageContext.request.contextPath}/rendezvous/jour" class="btn btn-secondary btn-sm">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="12" r="9" stroke="currentColor" stroke-width="1.8"/>
                    <path d="M12 7v5l3 2" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                </svg>
                Aujourd'hui
            </a>
            <a href="${pageContext.request.contextPath}/rendezvous/passes" class="btn btn-secondary btn-sm">⏪ Passés</a>
            <a href="${pageContext.request.contextPath}/rendezvous/liste" class="btn btn-secondary btn-sm">Tous</a>
            <a href="${pageContext.request.contextPath}/rendezvous/nouveau" class="btn btn-primary btn-sm">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                    <path d="M12 5v14M5 12h14" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/>
                </svg>
                Nouveau RDV
            </a>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th style="width:60px;">#</th>
                    <th>Patient</th>
                    <th>Médecin</th>
                    <th>Date &amp; Heure</th>
                    <th>Motif</th>
                    <th>Statut</th>
                    <th style="width:170px;">Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty rendezvous}">
                    <tr><td colspan="7" class="empty-state">
                        <div class="empty-icon">
                            <svg width="32" height="32" viewBox="0 0 24 24" fill="none">
                                <rect x="3" y="4" width="18" height="17" rx="2" stroke="currentColor" stroke-width="1.8"/>
                                <path d="M3 9h18M8 2v4M16 2v4" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                            </svg>
                        </div>
                        <h3 style="color:var(--teal-800);margin-bottom:.4rem;">Agenda libre</h3>
                        <p>Aucun rendez-vous dans cette vue.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="r" items="${rendezvous}">
                    <tr>
                        <td><span class="muted">#${r.id}</span></td>
                        <td>
                            <span class="avatar">${fn:toUpperCase(fn:substring(r.patient.prenom,0,1))}${fn:toUpperCase(fn:substring(r.patient.nom,0,1))}</span>
                            <strong>${r.patient.prenom} ${r.patient.nom}</strong>
                        </td>
                        <td>
                            <strong>Dr. ${r.medecin.prenom} ${r.medecin.nom}</strong><br>
                            <span class="badge badge-spec">${r.medecin.specialite}</span>
                        </td>
                        <td><span style="font-family:'JetBrains Mono',monospace;font-size:.85rem;color:var(--teal-800);">${r.dateRendezVous}</span></td>
                        <td><span class="muted">${r.motif}</span></td>
                        <td>
                            <span class="badge badge-${r.statut.name().toLowerCase()}">${r.statut}</span>
                        </td>
                        <td>
                            <c:if test="${r.statut.name() == 'PLANIFIE'}">
                                <a href="${pageContext.request.contextPath}/rendezvous/modifier?id=${r.id}" class="btn btn-warning btn-sm btn-icon" title="Modifier">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                        <path d="M4 20h4l11-11-4-4L4 16v4z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>
                                    </svg>
                                </a>
                                <a href="${pageContext.request.contextPath}/rendezvous/annuler?id=${r.id}"
                                   class="btn btn-danger btn-sm btn-icon"
                                   onclick="return confirm('Annuler ce rendez-vous ?')" title="Annuler">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                        <path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                                    </svg>
                                </a>
                                <a href="${pageContext.request.contextPath}/rendezvous/terminer?id=${r.id}"
                                   class="btn btn-success btn-sm btn-icon"
                                   onclick="return confirm('Marquer comme terminé ?')" title="Terminer">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                        <path d="M5 13l4 4L19 7" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/>
                                    </svg>
                                </a>
                            </c:if>
                        </td>
                    </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
