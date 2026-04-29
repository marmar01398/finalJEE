<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${empty patient ? 'Ajouter' : 'Modifier'} Patient — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <c:choose>
                <c:when test="${empty patient}">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
                        <circle cx="9" cy="8" r="4" stroke="var(--teal-700)" stroke-width="1.8"/>
                        <path d="M2 20c0-4 3-7 7-7s7 3 7 7" stroke="var(--teal-700)" stroke-width="1.8" stroke-linecap="round"/>
                        <path d="M19 8v6M16 11h6" stroke="var(--coral)" stroke-width="2" stroke-linecap="round"/>
                    </svg>
                    Nouveau patient
                </c:when>
                <c:otherwise>
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
                        <path d="M4 20h4l11-11-4-4L4 16v4z" stroke="var(--teal-700)" stroke-width="1.8" stroke-linejoin="round"/>
                    </svg>
                    Modifier le patient
                </c:otherwise>
            </c:choose>
            <small>${empty patient ? 'Création' : 'Édition'}</small>
        </h1>
        <a href="${pageContext.request.contextPath}/patients/liste" class="btn btn-secondary">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                <path d="M15 18l-6-6 6-6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
            Retour
        </a>
    </div>

    <div class="form-card">
        <div class="form-intro">
            <h3>Informations du patient</h3>
            <p>Remplissez les informations ci-dessous. Les champs marqués <span style="color:var(--coral);">*</span> sont obligatoires.</p>
        </div>

        <c:set var="action" value="${empty patient ? '/patients/ajouter' : '/patients/modifier'}"/>
        <form action="${pageContext.request.contextPath}${action}" method="post">
            <c:if test="${not empty patient}">
                <input type="hidden" name="id" value="${patient.id}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label for="nom">Nom <span class="req">*</span></label>
                    <input type="text" id="nom" name="nom" required value="${patient.nom}" placeholder="Dupont">
                </div>
                <div class="form-group">
                    <label for="prenom">Prénom <span class="req">*</span></label>
                    <input type="text" id="prenom" name="prenom" required value="${patient.prenom}" placeholder="Jean">
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email <span class="req">*</span></label>
                <input type="email" id="email" name="email" required value="${patient.email}" placeholder="jean.dupont@email.com">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input type="tel" id="telephone" name="telephone" value="${patient.telephone}" placeholder="06 12 34 56 78">
                </div>
                <div class="form-group">
                    <label for="dateNaissance">Date de naissance</label>
                    <input type="date" id="dateNaissance" name="dateNaissance" value="${patient.dateNaissance}">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M5 13l4 4L19 7" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                    ${empty patient ? 'Créer le dossier' : 'Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/patients/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
