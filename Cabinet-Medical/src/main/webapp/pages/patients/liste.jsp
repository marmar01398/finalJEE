<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Patients — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none">
                <circle cx="12" cy="8" r="4" stroke="var(--teal-700)" stroke-width="1.8"/>
                <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7" stroke="var(--teal-700)" stroke-width="1.8" stroke-linecap="round"/>
            </svg>
            Espace Patients
            <small>Dossiers numérisés</small>
        </h1>
        <a href="${pageContext.request.contextPath}/patients/formulaire" class="btn btn-primary">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                <path d="M12 5v14M5 12h14" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/>
            </svg>
            Nouveau patient
        </a>
    </div>

    <form class="search-bar" action="${pageContext.request.contextPath}/patients/rechercher" method="get">
        <input type="text" name="q" placeholder="🔎  Rechercher par nom ou email…" value="${query}">
        <button type="submit" class="btn btn-primary btn-sm">Rechercher</button>
        <a href="${pageContext.request.contextPath}/patients/liste" class="btn btn-secondary btn-sm">Réinitialiser</a>
    </form>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th style="width:60px;">#</th>
                    <th>Patient</th>
                    <th>Email</th>
                    <th>Téléphone</th>
                    <th>Date naissance</th>
                    <th style="width:220px;">Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty patients}">
                    <tr><td colspan="6" class="empty-state">
                        <div class="empty-icon">
                            <svg width="32" height="32" viewBox="0 0 24 24" fill="none">
                                <circle cx="12" cy="8" r="4" stroke="currentColor" stroke-width="1.8"/>
                                <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                            </svg>
                        </div>
                        <h3 style="color:var(--teal-800);margin-bottom:.4rem;">Aucun patient enregistré</h3>
                        <p>Commencez par ajouter votre premier dossier patient.</p>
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
                        <td><span class="muted">${p.dateNaissance}</span></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/patients/modifier?id=${p.id}" class="btn btn-warning btn-sm" title="Modifier">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                                    <path d="M4 20h4l11-11-4-4L4 16v4z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>
                                </svg>
                                Modifier
                            </a>
                            <a href="${pageContext.request.contextPath}/patients/supprimer?id=${p.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer ce patient ?')" title="Supprimer">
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
