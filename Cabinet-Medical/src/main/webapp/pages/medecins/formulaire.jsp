<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${empty medecin ? 'Ajouter' : 'Modifier'} Médecin — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">

    <div class="page-header">
        <h1>
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
                <path d="M12 2v5M9.5 4.5h5" stroke="var(--violet)" stroke-width="1.8" stroke-linecap="round"/>
                <rect x="4" y="7" width="16" height="14" rx="2" stroke="var(--violet)" stroke-width="1.8"/>
            </svg>
            ${empty medecin ? 'Nouveau médecin' : 'Modifier le médecin'}
            <small>${empty medecin ? 'Création' : 'Édition'}</small>
        </h1>
        <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none">
                <path d="M15 18l-6-6 6-6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
            Retour
        </a>
    </div>

    <div class="form-card">
        <div class="form-intro">
            <h3>Informations du praticien</h3>
            <p>Ajoutez ou modifiez un membre du corps médical. Les champs marqués <span style="color:var(--coral);">*</span> sont obligatoires.</p>
        </div>

        <c:set var="action" value="${empty medecin ? '/medecins/ajouter' : '/medecins/modifier'}"/>
        <form action="${pageContext.request.contextPath}${action}" method="post">
            <c:if test="${not empty medecin}">
                <input type="hidden" name="id" value="${medecin.id}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label for="nom">Nom <span class="req">*</span></label>
                    <input type="text" id="nom" name="nom" required value="${medecin.nom}" placeholder="Martin">
                </div>
                <div class="form-group">
                    <label for="prenom">Prénom <span class="req">*</span></label>
                    <input type="text" id="prenom" name="prenom" required value="${medecin.prenom}" placeholder="Sophie">
                </div>
            </div>

            <div class="form-group">
                <label for="specialite">Spécialité <span class="req">*</span></label>
                <select id="specialite" name="specialite" required>
                    <option value="">— Choisir une spécialité —</option>
                    <c:set var="specs" value="Généraliste,Cardiologue,Dermatologue,Gynécologue,Neurologue,Ophtalmologue,Orthopédiste,ORL,Pédiatre,Pneumologue,Psychiatre,Radiologue,Rhumatologue,Urologue"/>
                    <c:forTokens items="${specs}" delims="," var="s">
                        <option value="${s}" ${medecin.specialite == s ? 'selected' : ''}>${s}</option>
                    </c:forTokens>
                </select>
            </div>

            <div class="form-group">
                <label for="email">Email <span class="req">*</span></label>
                <input type="email" id="email" name="email" required value="${medecin.email}" placeholder="dr.martin@cabinet.fr">
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M5 13l4 4L19 7" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                    ${empty medecin ? 'Créer la fiche' : 'Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/medecins/liste" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
