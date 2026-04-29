package ma.cabinetmedical.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ma.cabinetmedical.ejb.interfaces.MedecinServiceLocal;
import ma.cabinetmedical.entities.Medecin;
import ma.cabinetmedical.entities.Patient;

import java.io.IOException;
import java.util.List;

@WebServlet("/medecins/*")
public class MedecinServlet extends HttpServlet {

    @EJB
    private MedecinServiceLocal medecinService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo();
        if (pathInfo == null) pathInfo = "/";

        switch (pathInfo) {
            case "/liste":
                listerMedecins(req, resp);
                break;
            case "/formulaire":
                afficherFormulaire(req, resp);
                break;
            case "/modifier":
                afficherFormulaireModification(req, resp);
                break;
            case "/supprimer":
                supprimerMedecin(req, resp);
                break;
            case "/rechercher":
                rechercherMedecins(req, resp);
                break;
            case "/patients":
                voirPatients(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/medecins/liste");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String pathInfo = req.getPathInfo();
        if (pathInfo == null) pathInfo = "/";

        switch (pathInfo) {
            case "/ajouter":
                ajouterMedecin(req, resp);
                break;
            case "/modifier":
                modifierMedecin(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/medecins/liste");
        }
    }

    private void listerMedecins(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Medecin> medecins = medecinService.listerTousMedecins();
        req.setAttribute("medecins", medecins);
        req.getRequestDispatcher("/pages/medecins/liste.jsp").forward(req, resp);
    }

    private void afficherFormulaire(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/pages/medecins/formulaire.jsp").forward(req, resp);
    }

    private void afficherFormulaireModification(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        Medecin m = medecinService.trouverMedecinParId(id);
        req.setAttribute("medecin", m);
        req.getRequestDispatcher("/pages/medecins/formulaire.jsp").forward(req, resp);
    }

    private void ajouterMedecin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            Medecin m = new Medecin(
                req.getParameter("nom"),
                req.getParameter("prenom"),
                req.getParameter("specialite"),
                req.getParameter("email")
            );
            medecinService.ajouterMedecin(m);
            req.getSession().setAttribute("successMsg", "Médecin ajouté avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "Erreur : " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/medecins/liste");
    }

    private void modifierMedecin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            Medecin m = medecinService.trouverMedecinParId(id);
            m.setNom(req.getParameter("nom"));
            m.setPrenom(req.getParameter("prenom"));
            m.setSpecialite(req.getParameter("specialite"));
            m.setEmail(req.getParameter("email"));
            medecinService.modifierMedecin(m);
            req.getSession().setAttribute("successMsg", "Médecin modifié avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "Erreur : " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/medecins/liste");
    }

    private void supprimerMedecin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            medecinService.supprimerMedecin(id);
            req.getSession().setAttribute("successMsg", "Médecin supprimé avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/medecins/liste");
    }

    private void rechercherMedecins(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String specialite = req.getParameter("specialite");
        List<Medecin> medecins = medecinService.rechercherParSpecialite(specialite != null ? specialite : "");
        req.setAttribute("medecins", medecins);
        req.setAttribute("query", specialite);
        req.getRequestDispatcher("/pages/medecins/liste.jsp").forward(req, resp);
    }

    private void voirPatients(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        Medecin medecin = medecinService.trouverMedecinParId(id);
        List<Patient> patients = medecinService.getPatientsParMedecin(id);
        req.setAttribute("medecin", medecin);
        req.setAttribute("patients", patients);
        req.getRequestDispatcher("/pages/medecins/patients.jsp").forward(req, resp);
    }
}
