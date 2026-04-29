<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Page introuvable — Cabinet Médical</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>
<div class="container">
    <div class="form-card text-center" style="margin-top:3rem;max-width:580px;margin-left:auto;margin-right:auto;">
        <div style="font-family:'Plus Jakarta Sans',sans-serif;font-size:6rem;font-weight:800;line-height:1;
                    background:linear-gradient(135deg,var(--teal-700),var(--coral));
                    -webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">
            404
        </div>
        <svg width="220" height="40" viewBox="0 0 220 40" style="margin: .5rem auto;display:block;">
            <path d="M0 20 L40 20 L48 5 L56 35 L64 20 L100 20 L108 8 L116 32 L124 20 L160 20 L168 12 L176 28 L184 20 L220 20"
                  stroke="var(--teal-500)" stroke-width="1.6" fill="none"/>
        </svg>
        <h2 style="font-size:1.5rem;color:var(--teal-900);margin-bottom:.6rem;">Cette page semble en consultation ailleurs</h2>
        <p class="muted" style="margin-bottom:1.5rem;">L'adresse demandée n'existe pas ou a été déplacée.</p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary">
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
