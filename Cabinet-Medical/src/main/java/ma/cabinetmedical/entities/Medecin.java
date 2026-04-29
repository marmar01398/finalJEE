package ma.cabinetmedical.entities;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "MEDECIN")
@NamedQueries({
    @NamedQuery(name = "Medecin.findAll", query = "SELECT m FROM Medecin m ORDER BY m.nom"),
    @NamedQuery(name = "Medecin.findBySpecialite", query = "SELECT m FROM Medecin m WHERE LOWER(m.specialite) LIKE LOWER(:specialite)"),
    @NamedQuery(name = "Medecin.findByNom", query = "SELECT m FROM Medecin m WHERE LOWER(m.nom) LIKE LOWER(:nom)")
})
public class Medecin implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 100)
    private String nom;

    @Column(nullable = false, length = 100)
    private String prenom;

    @Column(nullable = false, length = 150)
    private String specialite;

    @Column(nullable = false, unique = true, length = 150)
    private String email;

    @OneToMany(mappedBy = "medecin", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<RendezVous> rendezVousList = new ArrayList<>();

    public Medecin() {}

    public Medecin(String nom, String prenom, String specialite, String email) {
        this.nom = nom;
        this.prenom = prenom;
        this.specialite = specialite;
        this.email = email;
    }

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public String getSpecialite() { return specialite; }
    public void setSpecialite(String specialite) { this.specialite = specialite; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public List<RendezVous> getRendezVousList() { return rendezVousList; }
    public void setRendezVousList(List<RendezVous> rendezVousList) { this.rendezVousList = rendezVousList; }

    public String getNomComplet() {
        return "Dr. " + prenom + " " + nom;
    }

    @Override
    public String toString() {
        return "Medecin{id=" + id + ", nom='" + nom + "', specialite='" + specialite + "'}";
    }
}
