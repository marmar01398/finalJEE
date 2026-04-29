package ma.cabinetmedical.ejb.impl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import ma.cabinetmedical.ejb.interfaces.PatientServiceLocal;
import ma.cabinetmedical.entities.Patient;
import ma.cabinetmedical.entities.RendezVous;
import java.util.List;

@Stateless
public class PatientServiceImpl implements PatientServiceLocal {

    @PersistenceContext(unitName = "cabinetMedicalPU")
    private EntityManager em;

    @Override
    public void ajouterPatient(Patient patient) {
        em.persist(patient);
    }

    @Override
    public void modifierPatient(Patient patient) {
        em.merge(patient);
    }

    @Override
    public void supprimerPatient(Long id) throws Exception {
        if (aDesRendezVousActifs(id)) {
            throw new Exception("Impossible de supprimer : le patient a des rendez-vous actifs.");
        }
        Patient patient = em.find(Patient.class, id);
        if (patient != null) {
            em.remove(patient);
        }
    }

    @Override
    public Patient trouverPatientParId(Long id) {
        return em.find(Patient.class, id);
    }

    @Override
    public List<Patient> listerTousPatients() {
        return em.createNamedQuery("Patient.findAll", Patient.class).getResultList();
    }

    @Override
    public List<Patient> rechercherParNom(String nom) {
        return em.createNamedQuery("Patient.findByNom", Patient.class)
                 .setParameter("nom", "%" + nom + "%")
                 .getResultList();
    }

    @Override
    public Patient rechercherParEmail(String email) {
        List<Patient> results = em.createNamedQuery("Patient.findByEmail", Patient.class)
                                   .setParameter("email", email)
                                   .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public boolean aDesRendezVousActifs(Long patientId) {
        List<RendezVous> list = em.createNamedQuery("RendezVous.findActifsByPatient", RendezVous.class)
                                   .setParameter("patientId", patientId)
                                   .getResultList();
        return !list.isEmpty();
    }
}
