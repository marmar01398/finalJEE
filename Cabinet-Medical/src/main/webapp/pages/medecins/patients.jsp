<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Patientèle — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <span class="avatar violet" style="width:42px;height:42px;font-size:.95rem;margin-right:0;">
                ${fn:toUpperCase(fn:substring(medecin.prenom,0,1))}${fn:toUpperCase(fn:substring(medecin.nom,0,1))}
            </span>
            Dr. ${medecin.prenom} ${medecin.nom}
            <small>${medecin.specialite}</small>
        </h1>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                <path d="M15 18l-6-6 6-6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
            Retour à l'annuaire
        </a>
    </div>

    <div class="section-title">
        <div>
            <div class="kicker">// Patientèle</div>
            <h2>Patients suivis par ce praticien</h2>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th style="width:60px;">#</th>
                    <th>Patient</th>
                    <th>Email</th>
                    <th>Téléphone</th>
                </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty patients}">
                    <tr><td colspan="4" class="empty-state">
                        <div class="empty-icon">
                            <svg width="32" height="32" viewBox="0 0 24 24" fill="none">
                                <circle cx="9" cy="8" r="3" stroke="currentColor" stroke-width="1.7"/>
                                <path d="M3 19c0-3 2.7-5 6-5s6 2 6 5" stroke="currentColor" stroke-width="1.7"/>
                            </svg>
                        </div>
                        <h3 style="color:var(--teal-800);margin-bottom:.4rem;">Pas encore de patient</h3>
                        <p>Ce praticien n'a pas encore de patient associé.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="p" items="${patients}">
                    <tr>
                        <td><span class="muted">#${p.id}</span></td>
                        <td>
                            <span class="avatar">${fn:toUpperCase(fn:substring(p.prenom,0,1))}${fn:toUpperCase(fn:substring(p.nom,0,1))}</span>
                            <strong>${p.prenom} ${p.nom}</strong>
                        </td>
                        <td><a href="mailto:${p.email}" style="color:var(--teal-600);text-decoration:none;">${p.email}</a></td>
                        <td>${p.telephone}</td>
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
