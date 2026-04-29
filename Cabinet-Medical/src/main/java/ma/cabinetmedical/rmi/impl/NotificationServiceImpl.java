package ma.cabinetmedical.rmi.impl;

import jakarta.annotation.PostConstruct;
import jakarta.annotation.PreDestroy;
import jakarta.ejb.Singleton;
import jakarta.ejb.Startup;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import ma.cabinetmedical.rmi.interfaces.PatientCallback;
import ma.cabinetmedical.rmi.interfaces.PatientRemoteService;
import ma.cabinetmedical.entities.RendezVous;

import java.rmi.RemoteException;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.rmi.server.UnicastRemoteObject;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Singleton EJB qui démarre le serveur RMI au démarrage de l'application.
 */
@Singleton
@Startup
public class NotificationServiceImpl implements PatientRemoteService {

    private static NotificationServiceImpl instance;

    @PersistenceContext(unitName = "cabinetMedicalPU")
    private EntityManager em;

    private final Map<Long, PatientCallback> callbacks = new ConcurrentHashMap<>();

    private Registry registry;
    private PatientRemoteService stub;
    private static final int RMI_PORT = 1099;

    @PostConstruct
    public void demarrerServeurRMI() {
        try {
            instance = this;
            // Exporter le stub sans hériter de UnicastRemoteObject
            stub = (PatientRemoteService) UnicastRemoteObject.exportObject(this, 0);
            registry = LocateRegistry.createRegistry(RMI_PORT);
            registry.rebind(PatientRemoteService.BINDING_NAME, stub);
            System.out.println("[RMI] Serveur RMI démarré sur le port " + RMI_PORT);
        } catch (Exception e) {
            System.err.println("[RMI] Erreur démarrage serveur : " + e.getMessage());
        }
    }

    @PreDestroy
    public void arreterServeurRMI() {
        try {
            if (registry != null) {
                registry.unbind(PatientRemoteService.BINDING_NAME);
                UnicastRemoteObject.unexportObject(this, true);
            }
            System.out.println("[RMI] Serveur RMI arrêté.");
        } catch (Exception e) {
            System.err.println("[RMI] Erreur arrêt serveur : " + e.getMessage());
        }
    }

    public static NotificationServiceImpl getInstance() {
        return instance;
    }

    @Override
    public void enregistrerPatient(long patientId, PatientCallback callback) throws RemoteException {
        callbacks.put(patientId, callback);
        System.out.println("[RMI] Patient " + patientId + " enregistré.");
    }

    @Override
    public void desenregistrerPatient(long patientId) throws RemoteException {
        callbacks.remove(patientId);
        System.out.println("[RMI] Patient " + patientId + " désenregistré.");
    }

    @Override
    public List<String> getRendezVous(long patientId) throws RemoteException {
        List<String> result = new ArrayList<>();
        try {
            List<RendezVous> liste = em.createNamedQuery("RendezVous.findByPatient", RendezVous.class)
                    .setParameter("patientId", patientId)
                    .getResultList();
            for (RendezVous rdv : liste) {
                result.add(String.format("[%s] %s - %s (%s) | Motif: %s",
                        rdv.getStatut(),
                        rdv.getDateRendezVous(),
                        rdv.getMedecin().getNomComplet(),
                        rdv.getMedecin().getSpecialite(),
                        rdv.getMotif() != null ? rdv.getMotif() : "-"
                ));
            }
        } catch (Exception e) {
            result.add("Erreur : " + e.getMessage());
        }
        return result;
    }

    public void notifierPatient(Long patientId, String message) {
        PatientCallback callback = callbacks.get(patientId);
        if (callback != null) {
            try {
                callback.recevoirNotification(message);
                System.out.println("[RMI] Notification envoyée au patient " + patientId);
            } catch (RemoteException e) {
                System.err.println("[RMI] Patient " + patientId + " déconnecté.");
                callbacks.remove(patientId);
            }
        }
    }
}