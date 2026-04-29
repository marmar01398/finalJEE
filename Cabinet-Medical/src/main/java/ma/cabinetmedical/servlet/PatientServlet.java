package ma.cabinetmedical.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ma.cabinetmedical.ejb.interfaces.PatientServiceLocal;
import ma.cabinetmedical.entities.Patient;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/patients/*")
public class PatientServlet extends HttpServlet {

    @EJB
    private PatientServiceLocal patientService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo();
        if (pathInfo == null) pathInfo = "/";

        switch (pathInfo) {
            case "/liste":
                listerPatients(req, resp);
                break;
            case "/formulaire":
                afficherFormulaire(req, resp);
                break;
            case "/modifier":
                afficherFormulaireModification(req, resp);
                break;
            case "/supprimer":
                supprimerPatient(req, resp);
                break;
            case "/rechercher":
                rechercherPatients(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/patients/liste");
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
                ajouterPatient(req, resp);
                break;
            case "/modifier":
                modifierPatient(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/patients/liste");
        }
    }

    private void listerPatients(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Patient> patients = patientService.listerTousPatients();
        req.setAttribute("patients", patients);
        req.getRequestDispatcher("/pages/patients/liste.jsp").forward(req, resp);
    }

    private void afficherFormulaire(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/pages/patients/formulaire.jsp").forward(req, resp);
    }

    private void afficherFormulaireModification(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        Patient patient = patientService.trouverPatientParId(id);
        req.setAttribute("patient", patient);
        req.getRequestDispatcher("/pages/patients/formulaire.jsp").forward(req, resp);
    }

    private void ajouterPatient(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            Patient p = buildPatientFromRequest(req);
            patientService.ajouterPatient(p);
            req.getSession().setAttribute("successMsg", "Patient ajouté avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "Erreur : " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/patients/liste");
    }

    private void modifierPatient(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            Patient p = patientService.trouverPatientParId(id);
            p.setNom(req.getParameter("nom"));
            p.setPrenom(req.getParameter("prenom"));
            p.setEmail(req.getParameter("email"));
            p.setTelephone(req.getParameter("telephone"));
            String dn = req.getParameter("dateNaissance");
            if (dn != null && !dn.isEmpty()) p.setDateNaissance(LocalDate.parse(dn));
            patientService.modifierPatient(p);
            req.getSession().setAttribute("successMsg", "Patient modifié avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "Erreur : " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/patients/liste");
    }

    private void supprimerPatient(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            patientService.supprimerPatient(id);
            req.getSession().setAttribute("successMsg", "Patient supprimé avec succès !");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/patients/liste");
    }

    private void rechercherPatients(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String query = req.getParameter("q");
        List<Patient> patients;
        if (query != null && query.contains("@")) {
            Patient p = patientService.rechercherParEmail(query);
            patients = p != null ? List.of(p) : List.of();
        } else {
            patients = patientService.rechercherParNom(query != null ? query : "");
        }
        req.setAttribute("patients", patients);
        req.setAttribute("query", query);
        req.getRequestDispatcher("/pages/patients/liste.jsp").forward(req, resp);
    }

    private Patient buildPatientFromRequest(HttpServletRequest req) {
        Patient p = new Patient();
        p.setNom(req.getParameter("nom"));
        p.setPrenom(req.getParameter("prenom"));
        p.setEmail(req.getParameter("email"));
        p.setTelephone(req.getParameter("telephone"));
        String dn = req.getParameter("dateNaissance");
        if (dn != null && !dn.isEmpty()) p.setDateNaissance(LocalDate.parse(dn));
        return p;
    }
}
