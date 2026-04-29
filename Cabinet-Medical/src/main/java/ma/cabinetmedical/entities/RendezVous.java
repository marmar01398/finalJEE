package ma.cabinetmedical.entities;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "RENDEZVOUS")
@NamedQueries({
    @NamedQuery(name = "RendezVous.findAll",
        query = "SELECT r FROM RendezVous r ORDER BY r.dateRendezVous DESC"),
    @NamedQuery(name = "RendezVous.findByPatient",
        query = "SELECT r FROM RendezVous r WHERE r.patient.id = :patientId ORDER BY r.dateRendezVous DESC"),
    @NamedQuery(name = "RendezVous.findByMedecin",
        query = "SELECT r FROM RendezVous r WHERE r.medecin.id = :medecinId ORDER BY r.dateRendezVous"),
    @NamedQuery(name = "RendezVous.findDuJour",
        query = "SELECT r FROM RendezVous r WHERE r.dateRendezVous >= :debut AND r.dateRendezVous <= :fin ORDER BY r.dateRendezVous"),
    @NamedQuery(name = "RendezVous.findPasses",
        query = "SELECT r FROM RendezVous r WHERE r.dateRendezVous < :maintenant ORDER BY r.dateRendezVous DESC"),
    @NamedQuery(name = "RendezVous.findActifsByPatient",
        query = "SELECT r FROM RendezVous r WHERE r.patient.id = :patientId AND r.statut = 'PLANIFIE'"),
    @NamedQuery(name = "RendezVous.findActifsByMedecin",
        query = "SELECT r FROM RendezVous r WHERE r.medecin.id = :medecinId AND r.statut = 'PLANIFIE'"),
    @NamedQuery(name = "RendezVous.findFuturesByPatient",
        query = "SELECT r FROM RendezVous r WHERE r.patient.id = :patientId AND r.dateRendezVous >= :maintenant ORDER BY r.dateRendezVous"),
    @NamedQuery(name = "RendezVous.findPassesByPatient",
        query = "SELECT r FROM RendezVous r WHERE r.patient.id = :patientId AND r.dateRendezVous < :maintenant ORDER BY r.dateRendezVous DESC")
})
public class RendezVous implements Serializable {

    public enum Statut {
        PLANIFIE, TERMINE, ANNULE
    }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "patientId", nullable = false)
    private Patient patient;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "medecinId", nullable = false)
    private Medecin medecin;

    @Column(name = "date_rendez_vous", nullable = false)
    private LocalDateTime dateRendezVous;

    @Column(length = 500)
    private String motif;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private Statut statut = Statut.PLANIFIE;

    public RendezVous() {}

    public RendezVous(Patient patient, Medecin medecin, LocalDateTime dateRendezVous, String motif) {
        this.patient = patient;
        this.medecin = medecin;
        this.dateRendezVous = dateRendezVous;
        this.motif = motif;
        this.statut = Statut.PLANIFIE;
    }

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }

    public Medecin getMedecin() { return medecin; }
    public void setMedecin(Medecin medecin) { this.medecin = medecin; }

    public LocalDateTime getDateRendezVous() { return dateRendezVous; }
    public void setDateRendezVous(LocalDateTime dateRendezVous) { this.dateRendezVous = dateRendezVous; }

    public String getMotif() { return motif; }
    public void setMotif(String motif) { this.motif = motif; }

    public Statut getStatut() { return statut; }
    public void setStatut(Statut statut) { this.statut = statut; }

    @Override
    public String toString() {
        return "RendezVous{id=" + id + ", date=" + dateRendezVous + ", statut=" + statut + "}";
    }
}
