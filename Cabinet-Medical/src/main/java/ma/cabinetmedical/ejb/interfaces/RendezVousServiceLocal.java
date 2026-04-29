package ma.cabinetmedical.ejb.interfaces;

import jakarta.ejb.Local;
import ma.cabinetmedical.entities.Medecin;
import ma.cabinetmedical.entities.Patient;
import ma.cabinetmedical.entities.RendezVous;
import java.time.LocalDateTime;
import java.util.List;

@Local
public interface RendezVousServiceLocal {

    // Workflow Stateful : sélectionner patient et médecin avant de créer
    void selectionnerPatient(Long patientId);
    void selectionnerMedecin(Long medecinId);
    Patient getPatientSelectionne();
    Medecin getMedecinSelectionne();

    // CRUD
    RendezVous creerRendezVous(LocalDateTime dateRendezVous, String motif) throws Exception;
    void annulerRendezVous(Long id) throws Exception;
    void modifierHoraire(Long id, LocalDateTime nouvelleDate) throws Exception;
    void terminerRendezVous(Long id);
    RendezVous trouverParId(Long id);

    // Listes
    List<RendezVous> listerTousRendezVous();
    List<RendezVous> listerRendezVousDuJour();
    List<RendezVous> listerRendezVousPasses();
    List<RendezVous> listerParPatient(Long patientId);
    List<RendezVous> listerFutursParPatient(Long patientId);
    List<RendezVous> listerPassesParPatient(Long patientId);
}
