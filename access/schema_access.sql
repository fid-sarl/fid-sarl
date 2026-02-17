-- Schéma logique compatible Microsoft Access (Jet SQL adapté)

CREATE TABLE tblParcelles (
    ParcelleID AUTOINCREMENT PRIMARY KEY,
    NomParcelle TEXT(100) NOT NULL,
    SurfaceHa DOUBLE,
    TypeSol TEXT(50),
    Actif YESNO DEFAULT TRUE
);

CREATE TABLE tblCultures (
    CultureID AUTOINCREMENT PRIMARY KEY,
    NomCulture TEXT(100) NOT NULL,
    UniteRendement TEXT(30),
    Actif YESNO DEFAULT TRUE
);

CREATE TABLE tblCampagnes (
    CampagneID AUTOINCREMENT PRIMARY KEY,
    Annee SHORT,
    Saison TEXT(30),
    DateDebut DATETIME,
    DateFin DATETIME
);

CREATE TABLE tblProductionVegetale (
    ProdVegID AUTOINCREMENT PRIMARY KEY,
    CampagneID LONG NOT NULL,
    ParcelleID LONG NOT NULL,
    CultureID LONG NOT NULL,
    DateOperation DATETIME NOT NULL,
    TypeOperation TEXT(50),
    Quantite DOUBLE,
    Cout DOUBLE,
    Observation LONGTEXT,
    CreatedAt DATETIME DEFAULT NOW(),
    UpdatedAt DATETIME
);

CREATE TABLE tblCheptelLots (
    LotID AUTOINCREMENT PRIMARY KEY,
    Espece TEXT(50) NOT NULL,
    Race TEXT(50),
    DateEntree DATETIME,
    EffectifInitial LONG,
    EffectifActuel LONG,
    Observation LONGTEXT
);

CREATE TABLE tblSanteAnimale (
    SanteID AUTOINCREMENT PRIMARY KEY,
    LotID LONG NOT NULL,
    DateSoin DATETIME NOT NULL,
    TypeSoin TEXT(80),
    Produit TEXT(80),
    Cout DOUBLE,
    Veterinaire TEXT(80)
);

CREATE TABLE tblProduits (
    ProduitID AUTOINCREMENT PRIMARY KEY,
    CodeProduit TEXT(30),
    LibelleProduit TEXT(120) NOT NULL,
    Categorie TEXT(50),
    Unite TEXT(20),
    SeuilAlerte DOUBLE,
    Actif YESNO DEFAULT TRUE
);

CREATE TABLE tblStockMouvements (
    MouvementID AUTOINCREMENT PRIMARY KEY,
    ProduitID LONG NOT NULL,
    DateMouvement DATETIME NOT NULL,
    TypeMouvement TEXT(10) NOT NULL,
    Quantite DOUBLE NOT NULL,
    PrixUnitaire DOUBLE,
    ReferenceDoc TEXT(50),
    Observation LONGTEXT
);

CREATE TABLE tblClients (
    ClientID AUTOINCREMENT PRIMARY KEY,
    RaisonSociale TEXT(120) NOT NULL,
    Telephone TEXT(30),
    Localite TEXT(100),
    TypeClient TEXT(30)
);

CREATE TABLE tblVentes (
    VenteID AUTOINCREMENT PRIMARY KEY,
    DateVente DATETIME NOT NULL,
    ClientID LONG,
    ProduitID LONG NOT NULL,
    Quantite DOUBLE NOT NULL,
    PrixUnitaire DOUBLE NOT NULL,
    Montant DOUBLE,
    CanalVente TEXT(40),
    Encaisse YESNO DEFAULT FALSE
);

CREATE TABLE tblCharges (
    ChargeID AUTOINCREMENT PRIMARY KEY,
    DateCharge DATETIME NOT NULL,
    Categorie TEXT(50) NOT NULL,
    Libelle TEXT(120),
    Montant DOUBLE NOT NULL,
    CentreCout TEXT(50),
    ModePaiement TEXT(30),
    JustificatifRef TEXT(60)
);

CREATE TABLE tblPersonnel (
    PersonnelID AUTOINCREMENT PRIMARY KEY,
    NomComplet TEXT(120) NOT NULL,
    Sexe TEXT(10),
    TypeContrat TEXT(30),
    Poste TEXT(80),
    DateEmbauche DATETIME,
    Actif YESNO DEFAULT TRUE
);

CREATE TABLE tblPresence (
    PresenceID AUTOINCREMENT PRIMARY KEY,
    PersonnelID LONG NOT NULL,
    DatePresence DATETIME NOT NULL,
    Heures DOUBLE,
    Statut TEXT(20),
    Activite TEXT(80)
);

CREATE TABLE tblProjetsDurables (
    ProjetID AUTOINCREMENT PRIMARY KEY,
    TypeProjet TEXT(40) NOT NULL,
    DateSuivi DATETIME NOT NULL,
    QuantiteMatiere DOUBLE,
    QuantiteProduite DOUBLE,
    UniteProduit TEXT(20),
    ValeurEstimee DOUBLE,
    Observation LONGTEXT
);

CREATE INDEX idx_ProdVeg_Campagne ON tblProductionVegetale (CampagneID);
CREATE INDEX idx_Stock_Produit ON tblStockMouvements (ProduitID);
CREATE INDEX idx_Ventes_Date ON tblVentes (DateVente);
CREATE INDEX idx_Charges_Date ON tblCharges (DateCharge);
CREATE INDEX idx_Presence_Date ON tblPresence (DatePresence);

