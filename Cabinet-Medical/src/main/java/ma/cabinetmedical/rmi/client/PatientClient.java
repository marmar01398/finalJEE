package ma.cabinetmedical.rmi.client;

import ma.cabinetmedical.rmi.interfaces.PatientCallback;
import ma.cabinetmedical.rmi.interfaces.PatientRemoteService;

import java.rmi.RemoteException;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.rmi.server.UnicastRemoteObject;
import java.util.List;
import java.util.Scanner;

/**
 * Application cliente RMI pour le patient.
 * Lance une interface console permettant au patient de :
 * - Consulter ses rendez-vous
 * - Recevoir des notifications en temps réel
 *
 * USAGE : java -cp cabinet-medical.war ma.cabinetmedical.rmi.client.PatientClient <patientId>
 */
public class PatientClient extends UnicastRemoteObject implements PatientCallback {

    private final long patientId;

    public PatientClient(long patientId) throws RemoteException {
        super();
        this.patientId = patientId;
    }

    /**
     * Méthode Callback appelée par le SERVEUR pour envoyer des notifications.
     */
    @Override
    public void recevoirNotification(String message) throws RemoteException {
        System.out.println("\n╔══════════════════════════════════════════╗");
        System.out.println("║  🔔 NOTIFICATION REÇUE                   ║");
        System.out.println("╠══════════════════════════════════════════╣");
        System.out.println("║  " + message);
        System.out.println("╚══════════════════════════════════════════╝\n");
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.out.println("Usage: PatientClient <patientId>");
            System.out.println("Exemple: PatientClient 1");
            System.exit(1);
        }

        long patientId = Long.parseLong(args[0]);

        System.out.println("===========================================");
        System.out.println("   Cabinet Médical - Portail Patient");
        System.out.println("===========================================");
        System.out.println("Connexion au serveur RMI...");

        // Connexion au registre RMI
        Registry registry = LocateRegistry.getRegistry("localhost", 1099);
        PatientRemoteService service = (PatientRemoteService) registry.lookup(PatientRemoteService.BINDING_NAME);

        // Créer le client callback et s'enregistrer
        PatientClient client = new PatientClient(patientId);
        service.enregistrerPatient(patientId, client);

        System.out.println("✅ Connecté ! Vous recevrez les notifications en temps réel.");
        System.out.println("Patient ID : " + patientId);
        System.out.println();

        Scanner scanner = new Scanner(System.in);
        boolean running = true;

        while (running) {
            System.out.println("-------------------------------------------");
            System.out.println("1. Consulter mes rendez-vous");
            System.out.println("2. Quitter");
            System.out.print("Choix : ");

            String choix = scanner.nextLine().trim();
            switch (choix) {
                case "1":
                    System.out.println("\n📅 VOS RENDEZ-VOUS :");
                    System.out.println("-------------------------------------------");
                    List<String> rdvs = service.getRendezVous(patientId);
                    if (rdvs.isEmpty()) {
                        System.out.println("Aucun rendez-vous trouvé.");
                    } else {
                        for (int i = 0; i < rdvs.size(); i++) {
                            System.out.println((i + 1) + ". " + rdvs.get(i));
                        }
                    }
                    System.out.println();
                    break;
                case "2":
                    service.desenregistrerPatient(patientId);
                    System.out.println("Au revoir !");
                    running = false;
                    break;
                default:
                    System.out.println("Choix invalide.");
            }
        }

        scanner.close();
        System.exit(0);
    }
}
