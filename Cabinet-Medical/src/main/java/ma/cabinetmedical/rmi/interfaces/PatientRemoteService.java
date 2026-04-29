package ma.cabinetmedical.rmi.interfaces;

import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

/**
 * Interface RMI côté serveur : permet au client de s'enregistrer
 * et de consulter ses rendez-vous.
 */
public interface PatientRemoteService extends Remote {
    String BINDING_NAME = "PatientRemoteService";

    /**
     * Enregistre un patient pour recevoir des notifications en temps réel.
     */
    void enregistrerPatient(long patientId, PatientCallback callback) throws RemoteException;

    /**
     * Désenregistre un patient.
     */
    void desenregistrerPatient(long patientId) throws RemoteException;

    /**
     * Retourne les rendez-vous d'un patient (passés + futurs) sous forme de liste de chaînes.
     */
    List<String> getRendezVous(long patientId) throws RemoteException;
}
