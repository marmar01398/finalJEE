# 🏥 Cabinet Médical — Application JEE Complète

> **Technologies :** Servlets · EJB (Stateless + Stateful) · JPA · MySQL · Java RMI + Callback  
> **Serveur :** WildFly 27+ · **IDE :** IntelliJ IDEA · **JDK :** 21

---

## 📁 Structure du projet

```
cabinet-medical/
├── pom.xml
├── configure-wildfly.sh          ← Script de config datasource
├── sql/
│   └── init_database.sql         ← Script SQL (tables + données test)
└── src/main/
    ├── java/ma/cabinetmedical/
    │   ├── entities/              ← Entités JPA
    │   │   ├── Patient.java
    │   │   ├── Medecin.java
    │   │   └── RendezVous.java
    │   ├── ejb/
    │   │   ├── interfaces/        ← Interfaces EJB (@Local)
    │   │   │   ├── PatientServiceLocal.java
    │   │   │   ├── MedecinServiceLocal.java
    │   │   │   └── RendezVousServiceLocal.java
    │   │   └── impl/              ← Implémentations EJB
    │   │       ├── PatientServiceImpl.java   (@Stateless)
    │   │       ├── MedecinServiceImpl.java   (@Stateless)
    │   │       └── RendezVousServiceImpl.java (@Stateful)
    │   ├── servlet/               ← Contrôleurs HTTP
    │   │   ├── PatientServlet.java
    │   │   ├── MedecinServlet.java
    │   │   └── RendezVousServlet.java
    │   └── rmi/
    │       ├── interfaces/        ← Interfaces RMI
    │       │   ├── PatientRemoteService.java
    │       │   └── PatientCallback.java
    │       ├── impl/
    │       │   └── NotificationServiceImpl.java  (@Singleton @Startup)
    │       └── client/
    │           └── PatientClient.java  ← App cliente standalone
    ├── resources/META-INF/
    │   └── persistence.xml        ← Config JPA
    └── webapp/
        ├── index.jsp              ← Dashboard
        ├── css/style.css
        ├── WEB-INF/web.xml
        └── pages/
            ├── shared/            ← navbar, footer, erreurs
            ├── patients/          ← liste.jsp, formulaire.jsp
            ├── medecins/          ← liste.jsp, formulaire.jsp, patients.jsp
            └── rendezvous/        ← liste.jsp, formulaire.jsp, modifier.jsp
```

---

## ⚙️ Installation — Étape par étape

### 1. Prérequis

| Outil | Version | Téléchargement |
|-------|---------|----------------|
| JDK | 21 | https://adoptium.net |
| IntelliJ IDEA | 2023+ | https://www.jetbrains.com/idea |
| WildFly | 27+ | https://www.wildfly.org/downloads |
| MySQL | 8.x | https://dev.mysql.com/downloads |
| MySQL Connector/J | 8.3.0 | https://dev.mysql.com/downloads/connector/j |

---

### 2. Base de données MySQL

```bash
mysql -u root -p < sql/init_database.sql
```

Ou via MySQL Workbench : ouvrir et exécuter `sql/init_database.sql`.

---

### 3. Configuration WildFly

#### a) Démarrer WildFly
```bash
# Linux / macOS
$WILDFLY_HOME/bin/standalone.sh

# Windows
%WILDFLY_HOME%\bin\standalone.bat
```

#### b) Configurer la datasource (méthode CLI)
```bash
chmod +x configure-wildfly.sh
./configure-wildfly.sh
```

#### c) Ou manuellement via la console d'administration
Ouvrir **http://localhost:9990** → Subsystems → Datasources → Add:

| Champ | Valeur |
|-------|--------|
| JNDI Name | `java:/CabinetMedicalDS` |
| Driver | `mysql` |
| URL | `jdbc:mysql://localhost:3306/cabinet_medical?useSSL=false&serverTimezone=UTC` |
| Username | `root` |
| Password | `root` (ou votre mot de passe) |

---

### 4. Configuration IntelliJ IDEA

1. **Ouvrir le projet** : `File → Open` → sélectionner le dossier `cabinet-medical`
2. **Configurer le JDK 21** : `File → Project Structure → SDKs`
3. **Ajouter WildFly** :
   - `Run → Edit Configurations → + → JBoss/WildFly → Local`
   - Application server : pointer vers `$WILDFLY_HOME`
   - Deployment tab : `+ → Artifact → cabinet-medical:war (exploded)`
   - HTTP port : `8080`
4. **Construire** : `Build → Build Project`
5. **Déployer** : bouton ▶ (Run)

---

### 5. Accès à l'application

| Page | URL |
|------|-----|
| Dashboard | http://localhost:8080/cabinet-medical/ |
| Patients | http://localhost:8080/cabinet-medical/patients/liste |
| Médecins | http://localhost:8080/cabinet-medical/medecins/liste |
| Rendez-vous | http://localhost:8080/cabinet-medical/rendezvous/liste |

---

## 📡 Module RMI — Client Patient

### Lancer le client (dans un terminal séparé)

```bash
# Compiler si nécessaire
cd $WILDFLY_HOME/deployments
javac -cp cabinet-medical.war ma/cabinetmedical/rmi/client/PatientClient.java

# Lancer avec l'ID du patient (ex: patient #1)
java -cp cabinet-medical.war ma.cabinetmedical.rmi.client.PatientClient 1
```

### Fonctionnement du Callback RMI

```
┌─────────────────────────────────────────────────────────────┐
│                    SERVEUR (WildFfly)                        │
│                                                             │
│  RendezVousServiceImpl (EJB Stateful)                       │
│       │ creerRdv() / annulerRdv() / modifierHoraire()       │
│       ▼                                                     │
│  NotificationServiceImpl (EJB Singleton + RMI Server)       │
│       │ notifierPatient(patientId, message)                 │
│       ▼                                                     │
│  PatientCallback.recevoirNotification(message)  ────────────┼──▶  CLIENT
└─────────────────────────────────────────────────────────────┘     (PatientClient)
```

1. Le serveur RMI démarre automatiquement au démarrage de WildFly (`@Startup`)
2. Le client patient se connecte via `LocateRegistry.getRegistry("localhost", 1099)`
3. Il s'enregistre avec son `PatientCallback` (objet remote exporté)
4. À chaque événement (création/modification/annulation de RDV), le serveur appelle `callback.recevoirNotification(message)`
5. Le message s'affiche en temps réel dans le terminal du client

---

## 🏗️ Architecture MVC

```
Navigateur
    │  HTTP Request
    ▼
┌─────────────┐    @EJB inject    ┌──────────────────────┐
│  Servlet    │ ─────────────────▶│  EJB (Stateless /    │
│ (Controller)│                   │       Stateful)       │
│             │◀─────────────────│  (Service métier)     │
└─────────────┘    résultat       └──────────┬───────────┘
    │  setAttribute                          │ @PersistenceContext
    ▼                                        ▼
┌─────────────┐                   ┌──────────────────────┐
│  JSP (Vue)  │                   │  JPA / Hibernate     │
│             │                   │  EntityManager       │
└─────────────┘                   └──────────┬───────────┘
                                             │
                                             ▼
                                   ┌──────────────────────┐
                                   │  MySQL Database      │
                                   │  cabinet_medical     │
                                   └──────────────────────┘
```

---

## 🐛 Dépannage courant

| Problème | Solution |
|----------|----------|
| `JNDI lookup failed` | Vérifier le nom JNDI `java:/CabinetMedicalDS` dans standalone.xml |
| `Table doesn't exist` | Exécuter `init_database.sql` et vérifier `hbm2ddl.auto=update` |
| Port RMI 1099 occupé | `lsof -i :1099` puis `kill -9 <PID>` |
| `ClassNotFoundException` côté RMI | Vérifier que le classpath du client inclut les interfaces RMI |
| WildFly ne démarre pas | Vérifier les ports 8080 et 9990 libres |
