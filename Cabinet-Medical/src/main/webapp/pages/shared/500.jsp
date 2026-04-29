<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Erreur serveur — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">
    <div class="form-card text-center" style="margin-top:3rem;max-width:620px;margin-left:auto;margin-right:auto;">
        <div style="font-family:'Plus Jakarta Sans',sans-serif;font-size:6rem;font-weight:800;line-height:1;
                    background:linear-gradient(135deg,var(--coral),var(--violet));
                    -webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">
            500
        </div>
        <svg width="220" height="40" viewBox="0 0 220 40" style="margin: .5rem auto;display:block;">
            <path d="M0 20 L40 20 L48 5 L56 35 L60 20 L70 20" stroke="var(--coral)" stroke-width="1.6" fill="none"/>
            <path d="M70 20 L220 20" stroke="var(--coral)" stroke-width="1.6" fill="none" stroke-dasharray="4 4"/>
        </svg>
        <h2 style="font-size:1.5rem;color:var(--teal-900);margin-bottom:.6rem;">Un imprévu côté serveur</h2>
        <p class="muted" style="margin-bottom:1rem;">Nous sommes désolés, une erreur inattendue s'est produite. Notre équipe technique a été notifiée.</p>
        <% if (exception != null) { %>
            <div class="alert alert-danger" style="text-align:left;">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="1.8"/>
                    <path d="M12 8v5M12 16v.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                </svg>
                <div style="font-family:'JetBrains Mono',monospace;font-size:.82rem;">
                    <%= exception.getMessage() %>
                </div>
            </div>
        <% } %>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary" style="margin-top:.5rem;">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                <path d="M3 11l9-8 9 8v9a2 2 0 0 1-2 2h-4v-7h-6v7H5a2 2 0 0 1-2-2v-9z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>
            </svg>
            Retour à l'accueil
        </a>
    </div>
</div>
<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
