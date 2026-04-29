package ma.cabinetmedical.ejb.interfaces;

import jakarta.ejb.Local;
import ma.cabinetmedical.entities.Medecin;
import ma.cabinetmedical.entities.Patient;
import java.util.List;

@Local
public interface MedecinServiceLocal {

    void ajouterMedecin(Medecin medecin);
    void modifierMedecin(Medecin medecin);
    void supprimerMedecin(Long id) throws Exception;
    Medecin trouverMedecinParId(Long id);

    List<Medecin> listerTousMedecins();
    List<Medecin> rechercherParSpecialite(String specialite);

    List<Patient> getPatientsParMedecin(Long medecinId);
    boolean aDesRendezVous(Long medecinId);
}
