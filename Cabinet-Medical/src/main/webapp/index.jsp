<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cabinet Médical — Accueil</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/pages/shared/navbar.jsp"/>

<%-- ============ RECEPTION HERO ============ --%>
<section class="hero-reception">
    <div class="hero-grid">
        <div class="hero-text">
            <span class="hero-tag">
                <span class="pulse-dot"></span>
                Cabinet ouvert · Réception en ligne
            </span>

            <h1>Soins attentionnés,<br>
                <em>technologie&nbsp;intelligente.</em>
            </h1>

            <p class="lead">
                Bienvenue à la réception de votre cabinet médical. Suivez vos patients,
                coordonnez vos médecins et orchestrez vos rendez-vous depuis un seul
                tableau de bord élégant et fluide.
            </p>

            <div class="hero-cta">
                <a href="${pageContext.request.contextPath}/rendezvous/nouveau" class="btn btn-primary">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M12 5v14M5 12h14" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/>
                    </svg>
                    Prendre un rendez-vous
                </a>
                <a href="${pageContext.request.contextPath}/rendezvous/jour" class="btn btn-secondary">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <rect x="3" y="5" width="18" height="16" rx="2" stroke="currentColor" stroke-width="1.6"/>
                        <path d="M3 10h18M8 3v4M16 3v4" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/>
                    </svg>
                    Agenda du jour
                </a>
            </div>

            <div class="hero-stats">
                <div class="stat-chip">
                    <div class="num">24/7</div>
                    <div class="lbl">Disponibilité</div>
                </div>
                <div class="stat-chip">
                    <div class="num">14</div>
                    <div class="lbl">Spécialités</div>
                </div>
                <div class="stat-chip">
                    <div class="num">RMI</div>
                    <div class="lbl">Notifications live</div>
                </div>
            </div>
        </div>

        <%-- Realistic medical image with floating info cards --%>
        <div class="hero-image-wrap">
            <img src="${pageContext.request.contextPath}/images/med%20image.jpg"
                 alt="Médecin avec stéthoscope — réception du cabinet médical">

            <div class="float-card fc-top">
                <div class="fc-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                        <path d="M3 12h4l2 -6l4 12l2 -6h6" stroke="currentColor" stroke-width="2"
                              stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                </div>
                <div>
                    <div class="fc-num">Rythme stable</div>
                    <div class="fc-label">Cabinet en activité</div>
                </div>
            </div>

            <div class="float-card fc-bot">
                <div class="fc-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                        <path d="M12 22C12 22 4 14 4 9a8 8 0 0116 0c0 5-8 13-8 13z"
                              stroke="currentColor" stroke-width="1.8" fill="currentColor" fill-opacity=".15"/>
                    </svg>
                </div>
                <div>
                    <div class="fc-num">Soin humain</div>
                    <div class="fc-label">Au cœur du soin</div>
                </div>
            </div>
        </div>
    </div>

    <%-- Decorative ECG line at the bottom of hero --%>
    <svg class="ecg-line" viewBox="0 0 1200 60" preserveAspectRatio="none">
        <path d="M0 30 L150 30 L180 30 L200 10 L220 50 L240 30 L400 30 L430 30 L450 5 L470 55 L490 30 L700 30
                 L730 30 L750 12 L770 48 L790 30 L1000 30 L1030 30 L1050 8 L1070 52 L1090 30 L1200 30"
              stroke="rgba(199, 240, 229, .55)" stroke-width="1.5" fill="none"/>
    </svg>
</section>

<div class="container">

    <%-- Quick info strip --%>
    <div class="info-strip">
        <div class="info-tile">
            <div class="it-icon" style="background: var(--mint-100); color: var(--teal-700);">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="8" r="4" stroke="currentColor" stroke-width="1.7"/>
                    <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                </svg>
            </div>
            <div>
                <div class="it-num">Patients</div>
                <div class="it-lbl">Dossiers numérisés</div>
            </div>
        </div>
        <div class="info-tile">
            <div class="it-icon" style="background: var(--violet-soft); color: var(--violet);">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                    <path d="M12 2v5M9.5 4.5h5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                    <rect x="4" y="7" width="16" height="14" rx="2" stroke="currentColor" stroke-width="1.7"/>
                </svg>
            </div>
            <div>
                <div class="it-num">Médecins</div>
                <div class="it-lbl">14 spécialités actives</div>
            </div>
        </div>
        <div class="info-tile">
            <div class="it-icon" style="background: var(--amber-soft); color: var(--amber);">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                    <rect x="3" y="4" width="18" height="17" rx="2" stroke="currentColor" stroke-width="1.7"/>
                    <path d="M3 9h18M8 2v4M16 2v4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                </svg>
            </div>
            <div>
                <div class="it-num">Agenda</div>
                <div class="it-lbl">Planification temps-réel</div>
            </div>
        </div>
        <div class="info-tile">
            <div class="it-icon" style="background: var(--coral-soft); color: var(--coral);">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                    <path d="M3 11l18-7-7 18-2-8-9-3z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/>
                </svg>
            </div>
            <div>
                <div class="it-num">RMI Live</div>
                <div class="it-lbl">Notifications instantanées</div>
            </div>
        </div>
    </div>

    <%-- Section header --%>
    <div class="section-title">
        <div>
            <div class="kicker">// Espaces de travail</div>
            <h2>Que souhaitez-vous gérer aujourd'hui&nbsp;?</h2>
        </div>
    </div>

    <%-- Action cards --%>
    <div class="cards-grid">
        <a href="${pageContext.request.contextPath}/patients/liste" class="card card-green">
            <div class="card-icon">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="8" r="4" stroke="currentColor" stroke-width="1.7"/>
                    <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Patients</h2>
            <p>Consulter, ajouter et mettre à jour les dossiers patients en quelques clics.</p>
            <span class="card-arrow">Ouvrir l'espace →</span>
        </a>

        <a href="${pageContext.request.contextPath}/medecins/liste" class="card card-purple">
            <div class="card-icon">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="none">
                    <path d="M12 2v5M9.5 4.5h5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                    <rect x="4" y="7" width="16" height="14" rx="2" stroke="currentColor" stroke-width="1.7"/>
                    <path d="M9 13h6M9 16h4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Médecins</h2>
            <p>Annuaire complet du corps médical, par spécialité et patientèle.</p>
            <span class="card-arrow">Voir l'équipe →</span>
        </a>

        <a href="${pageContext.request.contextPath}/rendezvous/jour" class="card card-orange">
            <div class="card-icon">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="none">
                    <rect x="3" y="4" width="18" height="17" rx="2" stroke="currentColor" stroke-width="1.7"/>
                    <path d="M3 9h18M8 2v4M16 2v4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                    <path d="M8 14h3v3H8z" stroke="currentColor" stroke-width="1.4"/>
                </svg>
            </div>
            <h2>RDV du jour</h2>
            <p>Vue concentrée sur le planning d'aujourd'hui : ne rien manquer.</p>
            <span class="card-arrow">Ouvrir l'agenda →</span>
        </a>

        <a href="${pageContext.request.contextPath}/rendezvous/nouveau" class="card card-coral">
            <div class="card-icon">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="12" r="9" stroke="currentColor" stroke-width="1.7"/>
                    <path d="M12 8v8M8 12h8" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Nouveau RDV</h2>
            <p>Créez un rendez-vous et notifiez automatiquement le patient via RMI.</p>
            <span class="card-arrow">Réserver →</span>
        </a>
    </div>
</div>

<jsp:include page="/pages/shared/footer.jsp"/>
</body>
</html>
