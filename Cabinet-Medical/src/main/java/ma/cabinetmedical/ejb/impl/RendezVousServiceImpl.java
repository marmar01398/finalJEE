package ma.cabinetmedical.ejb.impl;

import jakarta.ejb.Stateful;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import ma.cabinetmedical.ejb.interfaces.RendezVousServiceLocal;
import ma.cabinetmedical.entities.Medecin;
import ma.cabinetmedical.entities.Patient;
import ma.cabinetmedical.entities.RendezVous;
import ma.cabinetmedical.rmi.impl.NotificationServiceImpl;

import java.time.LocalDateTime;
import java.util.List;

/**
 * EJB Stateful : maintient la sélection du patient et du médecin
 * pendant la session de création d'un rendez-vous.
 */
@Stateful
public class RendezVousServiceImpl implements RendezVousServiceLocal {

    @PersistenceContext(unitName = "cabinetMedicalPU")
    private EntityManager em;

    // État conservé entre les appels (Stateful)
    private Patient patientSelectionne;
    private Medecin medecinSelectionne;

    @Override
    public void selectionnerPatient(Long patientId) {
        this.patientSelectionne = em.find(Patient.class, patientId);
    }

    @Override
    public void selectionnerMedecin(Long medecinId) {
        this.medecinSelectionne = em.find(Medecin.class, medecinId);
    }

    @Override
    public Patient getPatientSelectionne() {
        return patientSelectionne;
    }

    @Override
    public Medecin getMedecinSelectionne() {
        return medecinSelectionne;
    }

    @Override
    public RendezVous creerRendezVous(LocalDateTime dateRendezVous, String motif) throws Exception {
        if (patientSelectionne == null || medecinSelectionne == null) {
            throw new Exception("Veuillez sélectionner un patient et un médecin.");
        }
        RendezVous rdv = new RendezVous(patientSelectionne, medecinSelectionne, dateRendezVous, motif);
        em.persist(rdv);
        em.flush();

        // Notification RMI
        try {
            NotificationServiceImpl.getInstance().notifierPatient(
                patientSelectionne.getId(),
                "Nouveau rendez-vous créé le " + dateRendezVous + " avec " + medecinSelectionne.getNomComplet()
            );
        } catch (Exception e) {
            System.err.println("[RMI] Impossible d'envoyer la notification : " + e.getMessage());
        }

        // Réinitialiser l'état
        this.patientSelectionne = null;
        this.medecinSelectionne = null;
        return rdv;
    }

    @Override
    public void annulerRendezVous(Long id) throws Exception {
        RendezVous rdv = em.find(RendezVous.class, id);
        if (rdv == null) throw new Exception("Rendez-vous introuvable.");
        if (rdv.getStatut() == RendezVous.Statut.ANNULE) throw new Exception("Ce rendez-vous est déjà annulé.");

        rdv.setStatut(RendezVous.Statut.ANNULE);
        em.merge(rdv);

        // Notification RMI
        try {
            NotificationServiceImpl.getInstance().notifierPatient(
                rdv.getPatient().getId(),
                "Votre rendez-vous du " + rdv.getDateRendezVous() + " a été annulé."
            );
        } catch (Exception e) {
            System.err.println("[RMI] Impossible d'envoyer la notification : " + e.getMessage());
        }
    }

    @Override
    public void modifierHoraire(Long id, LocalDateTime nouvelleDate) throws Exception {
        RendezVous rdv = em.find(RendezVous.class, id);
        if (rdv == null) throw new Exception("Rendez-vous introuvable.");
        if (rdv.getStatut() == RendezVous.Statut.ANNULE) throw new Exception("Impossible de modifier un rendez-vous annulé.");

        LocalDateTime ancienneDate = rdv.getDateRendezVous();
        rdv.setDateRendezVous(nouvelleDate);
        em.merge(rdv);

        // Notification RMI
        try {
            NotificationServiceImpl.getInstance().notifierPatient(
                rdv.getPatient().getId(),
                "Votre rendez-vous du " + ancienneDate + " a été reporté au " + nouvelleDate
            );
        } catch (Exception e) {
            System.err.println("[RMI] Impossible d'envoyer la notification : " + e.getMessage());
        }
    }

    @Override
    public void terminerRendezVous(Long id) {
        RendezVous rdv = em.find(RendezVous.class, id);
        if (rdv != null) {
            rdv.setStatut(RendezVous.Statut.TERMINE);
            em.merge(rdv);
        }
    }

    @Override
    public RendezVous trouverParId(Long id) {
        return em.find(RendezVous.class, id);
    }

    @Override
    public List<RendezVous> listerTousRendezVous() {
        return em.createNamedQuery("RendezVous.findAll", RendezVous.class).getResultList();
    }

    @Override
    public List<RendezVous> listerRendezVousDuJour() {
        LocalDateTime debut = LocalDateTime.now().toLocalDate().atStartOfDay();
        LocalDateTime fin = debut.plusDays(1).minusSeconds(1);
        return em.createNamedQuery("RendezVous.findDuJour", RendezVous.class)
                 .setParameter("debut", debut)
                 .setParameter("fin", fin)
                 .getResultList();
    }

    @Override
    public List<RendezVous> listerRendezVousPasses() {
        return em.createNamedQuery("RendezVous.findPasses", RendezVous.class)
                 .setParameter("maintenant", LocalDateTime.now())
                 .getResultList();
    }

    @Override
    public List<RendezVous> listerParPatient(Long patientId) {
        return em.createNamedQuery("RendezVous.findByPatient", RendezVous.class)
                 .setParameter("patientId", patientId)
                 .getResultList();
    }

    @Override
    public List<RendezVous> listerFutursParPatient(Long patientId) {
        return em.createNamedQuery("RendezVous.findFuturesByPatient", RendezVous.class)
                 .setParameter("patientId", patientId)
                 .setParameter("maintenant", LocalDateTime.now())
                 .getResultList();
    }

    @Override
    public List<RendezVous> listerPassesParPatient(Long patientId) {
        return em.createNamedQuery("RendezVous.findPassesByPatient", RendezVous.class)
                 .setParameter("patientId", patientId)
                 .setParameter("maintenant", LocalDateTime.now())
                 .getResultList();
    }
}
