package ma.cabinetmedical.rmi.interfaces;

import java.rmi.Remote;
import java.rmi.RemoteException;

/**
 * Interface Callback RMI : implémentée côté client.
 * Le serveur appelle cette méthode pour envoyer des notifications au patient.
 */
public interface PatientCallback extends Remote {

    /**
     * Reçoit une notification envoyée par le serveur.
     * @param message Le message de notification (création, modification, annulation)
     */
    void recevoirNotification(String message) throws RemoteException;
}
