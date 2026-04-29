<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Médecins — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none">
                <path d="M12 2v5M9.5 4.5h5" stroke="var(--violet)" stroke-width="1.8" stroke-linecap="round"/>
                <rect x="4" y="7" width="16" height="14" rx="2" stroke="var(--violet)" stroke-width="1.8"/>
                <path d="M9 13h6M9 16h4" stroke="var(--violet)" stroke-width="1.8" stroke-linecap="round"/>
            </svg>
            Corps Médical
            <small>Annuaire des praticiens</small>
        </h1>
        <a href="${pageContext.request.contextPath}/medecins/formulaire" class="btn btn-primary">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                <path d="M12 5v14M5 12h14" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/>
            </svg>
            Ajouter un médecin
        </a>
    </div>

    <form class="search-bar" action="${pageContext.request.contextPath}/medecins/rechercher" method="get">
        <input type="text" name="specialite" placeholder="🔎  Filtrer par spécialité (cardiologue, pédiatre…)" value="${query}">
        <button type="submit" class="btn btn-primary btn-sm">Rechercher</button>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary btn-sm">Réinitialiser</a>
    </form>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th style="width:60px;">#</th>
                    <th>Praticien</th>
                    <th>Spécialité</th>
                    <th>Email</th>
                    <th style="width:300px;">Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty medecins}">
                    <tr><td colspan="5" class="empty-state">
                        <div class="empty-icon">
                            <svg width="32" height="32" viewBox="0 0 24 24" fill="none">
                                <path d="M12 2v5M9.5 4.5h5" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                                <rect x="4" y="7" width="16" height="14" rx="2" stroke="currentColor" stroke-width="1.8"/>
                            </svg>
                        </div>
                        <h3 style="color:var(--teal-800);margin-bottom:.4rem;">Aucun médecin enregistré</h3>
                        <p>Constituez votre équipe en ajoutant un premier praticien.</p>
                    </td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="m" items="${medecins}">
                    <tr>
                        <td><span class="muted">#${m.id}</span></td>
                        <td>
                            <span class="avatar violet">${fn:toUpperCase(fn:substring(m.prenom,0,1))}${fn:toUpperCase(fn:substring(m.nom,0,1))}</span>
                            <strong>Dr. ${m.prenom} ${m.nom}</strong>
                        </td>
                        <td><span class="badge badge-spec">${m.specialite}</span></td>
                        <td><a href="mailto:${m.email}" style="color:var(--teal-600);text-decoration:none;">${m.email}</a></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/medecins/patients?id=${m.id}" class="btn btn-secondary btn-sm">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                    <circle cx="9" cy="8" r="3" stroke="currentColor" stroke-width="1.7"/>
                                    <path d="M3 19c0-3 2.7-5 6-5s6 2 6 5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                                    <circle cx="17" cy="9" r="2" stroke="currentColor" stroke-width="1.5"/>
                                </svg>
                                Patientèle
                            </a>
                            <a href="${pageContext.request.contextPath}/medecins/modifier?id=${m.id}" class="btn btn-warning btn-sm">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                    <path d="M4 20h4l11-11-4-4L4 16v4z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>
                                </svg>
                            </a>
                            <a href="${pageContext.request.contextPath}/medecins/supprimer?id=${m.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer ce médecin ?')">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                    <path d="M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                                </svg>
                            </a>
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
