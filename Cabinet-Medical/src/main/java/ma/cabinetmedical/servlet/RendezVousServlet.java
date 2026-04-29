package ma.cabinetmedical.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ma.cabinetmedical.ejb.interfaces.MedecinServiceLocal;
import ma.cabinetmedical.ejb.interfaces.PatientServiceLocal;
import ma.cabinetmedical.ejb.interfaces.RendezVousServiceLocal;
import ma.cabinetmedical.entities.RendezVous;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/rendezvous/*")
public class RendezVousServlet extends HttpServlet {

    @EJB
    private RendezVousServiceLocal rdvService;

    @EJB
    private PatientServiceLocal patientService;

    @EJB
    private MedecinServiceLocal medecinService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo();
        if (pathInfo == null) pathInfo = "/";

        switch (pathInfo) {
            case "/liste":
                listerTous(req, resp);
                break;
            case "/jour":
                listerDuJour(req, resp);
                break;
            case "/passes":
                listerPasses(req, resp);
                break;
            case "/nouveau":
                afficherFormulaire(req, resp);
                break;
            case "/selectionner-patient":
                selectionnerPatient(req, resp);
                break;
            case "/selectionner-medecin":
                selectionnerMedecin(req, resp);
                break;
            case "/annuler":
                annulerRdv(req, resp);
                break;
            case "/modifier":
                afficherFormulaireModification(req, resp);
                break;
            case "/terminer":
                terminerRdv(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/rendezvous/liste");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String pathInfo = req.getPathInfo();
        if (pathInfo == null) pathInfo = "/";

        switch (pathInfo) {
            case "/creer":
                creerRdv(req, resp);
                break;
            case "/modifier":
                modifierHoraire(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/rendezvous/liste");
        }
    }

    private void listerTous(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<RendezVous> liste = rdvService.listerTousRendezVous();
        req.setAttribute("rendezvous", liste);
        req.setAttribute("titre", "Tous les rendez-vous");
        req.getRequestDispatcher("/pages/rendezvous/liste.jsp").forward(req, resp);
    }

    private void listerDuJour(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<RendezVous> liste = rdvService.listerRendezVousDuJour();
        req.setAttribute("rendezvous", liste);
        req.setAttribute("titre", "Rendez-vous du jour");
        req.getRequestDispatcher("/pages/rendezvous/liste.jsp").forward(req, resp);
    }

    private void listerPasses(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<RendezVous> liste = rdvService.listerRendezVousPasses();
        req.setAttribute("rendezvous", liste);
        req.setAttribute("titre", "Rendez-vous passés");
        req.getRequestDispatcher("/pages/rendezvous/liste.jsp").forward(req, resp);
    }

    private void afficherFormulaire(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("patients", patientService.listerTousPatients());
        req.setAttribute("medecins", medecinService.listerTousMedecins());
        req.getRequestDispatcher("/pages/rendezvous/formulaire.jsp").forward(req, resp);
    }

    private void selectionnerPatient(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Long patientId = Long.parseLong(req.getParameter("patientId"));
        rdvService.selectionnerPatient(patientId);
        resp.sendRedirect(req.getContextPath() + "/rendezvous/nouveau");
    }

    private void selectionnerMedecin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Long medecinId = Long.parseLong(req.getParameter("medecinId"));
        rdvService.selectionnerMedecin(medecinId);
        resp.sendRedirect(req.getContextPath() + "/rendezvous/nouveau");
    }

    private void creerRdv(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        try {
            Long patientId = Long.parseLong(req.getParameter("patientId"));
            Long medecinId = Long.parseLong(req.getParameter("medecinId"));
            String dateStr = req.getParameter("dateRendezVous");
            String motif = req.getParameter("motif");

            rdvService.selectionnerPatient(patientId);
            rdvService.selectionnerMedecin(medecinId);
            rdvService.creerRendezVous(LocalDateTime.parse(dateStr), motif);
            req.getSession().setAttribute("successMsg", "Rendez-vous créé avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "Erreur : " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/rendezvous/liste");
    }

    private void annulerRdv(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            rdvService.annulerRendezVous(id);
            req.getSession().setAttribute("successMsg", "Rendez-vous annulé.");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/rendezvous/liste");
    }

    private void afficherFormulaireModification(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        RendezVous rdv = rdvService.trouverParId(id);
        req.setAttribute("rdv", rdv);
        req.getRequestDispatcher("/pages/rendezvous/modifier.jsp").forward(req, resp);
    }

    private void modifierHoraire(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            String dateStr = req.getParameter("dateRendezVous");
            rdvService.modifierHoraire(id, LocalDateTime.parse(dateStr));
            req.getSession().setAttribute("successMsg", "Horaire modifié avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/rendezvous/liste");
    }

    private void terminerRdv(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        rdvService.terminerRendezVous(id);
        req.getSession().setAttribute("successMsg", "Rendez-vous marqué comme terminé.");
        resp.sendRedirect(req.getContextPath() + "/rendezvous/liste");
    }
}
