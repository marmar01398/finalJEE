-- =====================================================
-- Script d'initialisation de la base de données
-- Cabinet Médical - JEE Application
-- =====================================================

CREATE DATABASE IF NOT EXISTS cabinet_medical
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE cabinet_medical;

-- ===== TABLE PATIENT =====
CREATE TABLE IF NOT EXISTS PATIENT (
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    nom           VARCHAR(100) NOT NULL,
    prenom        VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    telephone     VARCHAR(20),
    date_naissance DATE,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===== TABLE MEDECIN =====
CREATE TABLE IF NOT EXISTS MEDECIN (
    id         BIGINT       NOT NULL AUTO_INCREMENT,
    nom        VARCHAR(100) NOT NULL,
    prenom     VARCHAR(100) NOT NULL,
    specialite VARCHAR(150) NOT NULL,
    email      VARCHAR(150) NOT NULL UNIQUE,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===== TABLE RENDEZVOUS =====
CREATE TABLE IF NOT EXISTS RENDEZVOUS (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    patientId        BIGINT       NOT NULL,
    medecinId        BIGINT       NOT NULL,
    date_rendez_vous DATETIME     NOT NULL,
    motif            VARCHAR(500),
    statut           VARCHAR(20)  NOT NULL DEFAULT 'PLANIFIE',
    PRIMARY KEY (id),
    CONSTRAINT fk_rdv_patient FOREIGN KEY (patientId) REFERENCES PATIENT(id),
    CONSTRAINT fk_rdv_medecin FOREIGN KEY (medecinId) REFERENCES MEDECIN(id),
    CONSTRAINT chk_statut CHECK (statut IN ('PLANIFIE','TERMINE','ANNULE'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===== DONNÉES DE TEST =====

INSERT INTO MEDECIN (nom, prenom, specialite, email) VALUES
('Benali',    'Karim',   'Généraliste',   'k.benali@cabinet.ma'),
('Moussaoui', 'Fatima',  'Cardiologue',   'f.moussaoui@cabinet.ma'),
('Tazi',      'Youssef', 'Pédiatre',      'y.tazi@cabinet.ma'),
('Alaoui',    'Sanaa',   'Dermatologue',  's.alaoui@cabinet.ma'),
('Naciri',    'Omar',    'Orthopédiste',  'o.naciri@cabinet.ma');

INSERT INTO PATIENT (nom, prenom, email, telephone, date_naissance) VALUES
('El Idrissi', 'Mohammed', 'm.elidrissi@email.ma',  '0612345678', '1985-03-15'),
('Cherkaoui',  'Amina',    'a.cherkaoui@email.ma',  '0623456789', '1992-07-22'),
('Benkirane',  'Yassine',  'y.benkirane@email.ma',  '0634567890', '1978-11-05'),
('Lahlou',     'Zineb',    'z.lahlou@email.ma',     '0645678901', '2001-01-30'),
('Hassani',    'Rachid',   'r.hassani@email.ma',    '0656789012', '1965-09-18');

INSERT INTO RENDEZVOUS (patientId, medecinId, date_rendez_vous, motif, statut) VALUES
(1, 1, DATE_ADD(NOW(), INTERVAL  1 DAY),  'Consultation de routine',        'PLANIFIE'),
(2, 2, DATE_ADD(NOW(), INTERVAL  2 DAY),  'Bilan cardiaque annuel',         'PLANIFIE'),
(3, 3, DATE_ADD(NOW(), INTERVAL  3 DAY),  'Suivi vaccination',              'PLANIFIE'),
(1, 4, DATE_SUB(NOW(), INTERVAL  5 DAY),  'Allergie cutanée',               'TERMINE'),
(4, 1, DATE_SUB(NOW(), INTERVAL 10 DAY),  'Fièvre persistante',             'TERMINE'),
(5, 5, DATE_SUB(NOW(), INTERVAL  2 DAY),  'Douleurs lombaires',             'ANNULE'),
(2, 1, NOW(),                             'Renouvellement ordonnance',       'PLANIFIE'),
(3, 2, DATE_ADD(NOW(), INTERVAL  7 DAY),  'Résultats analyses sanguines',   'PLANIFIE');
