package ma.cabinetmedical.ejb.impl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import ma.cabinetmedical.ejb.interfaces.MedecinServiceLocal;
import ma.cabinetmedical.entities.Medecin;
import ma.cabinetmedical.entities.Patient;
import ma.cabinetmedical.entities.RendezVous;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Stateless
public class MedecinServiceImpl implements MedecinServiceLocal {

    @PersistenceContext(unitName = "cabinetMedicalPU")
    private EntityManager em;

    @Override
    public void ajouterMedecin(Medecin medecin) {
        em.persist(medecin);
    }

    @Override
    public void modifierMedecin(Medecin medecin) {
        em.merge(medecin);
    }

    @Override
    public void supprimerMedecin(Long id) throws Exception {
        if (aDesRendezVous(id)) {
            throw new Exception("Impossible de supprimer : le médecin a des rendez-vous associés.");
        }
        Medecin medecin = em.find(Medecin.class, id);
        if (medecin != null) {
            em.remove(medecin);
        }
    }

    @Override
    public Medecin trouverMedecinParId(Long id) {
        return em.find(Medecin.class, id);
    }

    @Override
    public List<Medecin> listerTousMedecins() {
        return em.createNamedQuery("Medecin.findAll", Medecin.class).getResultList();
    }

    @Override
    public List<Medecin> rechercherParSpecialite(String specialite) {
        return em.createNamedQuery("Medecin.findBySpecialite", Medecin.class)
                 .setParameter("specialite", "%" + specialite + "%")
                 .getResultList();
    }

    @Override
    public List<Patient> getPatientsParMedecin(Long medecinId) {
        List<RendezVous> rdvs = em.createNamedQuery("RendezVous.findByMedecin", RendezVous.class)
                                   .setParameter("medecinId", medecinId)
                                   .getResultList();
        // Récupérer les patients uniques
        return rdvs.stream()
                   .map(RendezVous::getPatient)
                   .distinct()
                   .collect(Collectors.toList());
    }

    @Override
    public boolean aDesRendezVous(Long medecinId) {
        List<RendezVous> list = em.createNamedQuery("RendezVous.findActifsByMedecin", RendezVous.class)
                                   .setParameter("medecinId", medecinId)
                                   .getResultList();
        return !list.isEmpty();
    }
}
