package ma.cabinetmedical.ejb.interfaces;

import jakarta.ejb.Local;
import ma.cabinetmedical.entities.Patient;
import java.util.List;

@Local
public interface PatientServiceLocal {

    // CRUD
    void ajouterPatient(Patient patient);
    void modifierPatient(Patient patient);
    void supprimerPatient(Long id) throws Exception;
    Patient trouverPatientParId(Long id);

    // Recherche
    List<Patient> listerTousPatients();
    List<Patient> rechercherParNom(String nom);
    Patient rechercherParEmail(String email);

    // Vérification
    boolean aDesRendezVousActifs(Long patientId);
}
