<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String reqUri = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
    if (reqUri == null) reqUri = request.getRequestURI();
    if (reqUri == null) reqUri = "";
    String ctx = request.getContextPath();
    String path = reqUri.startsWith(ctx) ? reqUri.substring(ctx.length()) : reqUri;
%>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/">
        <div class="brand-logo">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" style="position:relative;z-index:1;">
                <path d="M3 12h3l2 -7l4 14l2 -7h7" stroke="#FBF7F1" stroke-width="2"
                      stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
        </div>
        <span>
            Cabinet&nbsp;Médical
            <small>JEE · EJB · JPA · RMI</small>
        </span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/" <%= path.equals("/") || path.isEmpty() ? "class=\"active\"" : "" %>>Accueil</a>
        <a href="${pageContext.request.contextPath}/patients/liste" <%= path.startsWith("/patients") ? "class=\"active\"" : "" %>>Patients</a>
        <a href="${pageContext.request.contextPath}/medecins/liste" <%= path.startsWith("/medecins") ? "class=\"active\"" : "" %>>Médecins</a>
        <a href="${pageContext.request.contextPath}/rendezvous/jour" <%= path.equals("/rendezvous/jour") ? "class=\"active\"" : "" %>>RDV du jour</a>
        <a href="${pageContext.request.contextPath}/rendezvous/liste" <%= path.equals("/rendezvous/liste") || path.equals("/rendezvous/passes") ? "class=\"active\"" : "" %>>Tous les RDV</a>
        <a href="${pageContext.request.contextPath}/rendezvous/nouveau" <%= path.equals("/rendezvous/nouveau") ? "class=\"active\"" : "" %>>Nouveau RDV</a>
    </div>
</nav>

<%-- Messages flash --%>
<%
    String successMsg = (String) session.getAttribute("successMsg");
    String errorMsg   = (String) session.getAttribute("errorMsg");
    if (successMsg != null || errorMsg != null) {
%>
<div class="container" style="padding-bottom:0; padding-top:1rem;">
<%
    if (successMsg != null) { session.removeAttribute("successMsg"); %>
    <div class="alert alert-success">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
            <circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="1.8"/>
            <path d="M8 12.5l3 3 5-6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
        <%= successMsg %>
    </div>
<%  }
    if (errorMsg != null) { session.removeAttribute("errorMsg"); %>
    <div class="alert alert-danger">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
            <circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="1.8"/>
            <path d="M9 9l6 6M15 9l-6 6" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
        </svg>
        <%= errorMsg %>
    </div>
<%  } %>
</div>
<% } %>
