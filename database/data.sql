-- INSERER LES INFOS :

--data : categorie : 
INSERT INTO categories (name, description, type)
VALUES ("Alimentation", "Achats alimentaires et courses", 0);

INSERT INTO categories (name, description, type)
VALUES ("Transport", "Déplacements, carburant et taxis", 0);

INSERT INTO categories (name, description, type)
VALUES ("Logement", "Loyer, électricité et eau", 0);

INSERT INTO categories (name, description, type)
VALUES ("Santé", "Médicaments et consultations médicales", 0);

INSERT INTO categories (name, description, type)
VALUES ("Salaire", "Revenus provenant du travail", 1);

INSERT INTO categories (name, description, type)
VALUES ("Loisirs", "Cinéma, restaurants et voyages", 0);

SELECT * FROM categories;

-- data : transactions :
INSERT INTO transactions (
        amount,
        description,
        type,
        transaction_date,
        category_id
    )
VALUES (
        8500.00,
        "Salaire mensuel",
        "income",
        "2026-01-01",
        5
    ),
    (
        450.00,
        "Courses au supermarché",
        "expense",
        "2026-01-02",
        1
    ),
    (
        120.00,
        "Taxi",
        "expense",
        "2026-01-03",
        2
    ),
    (
        2500.00,
        "Paiement du loyer",
        "expense",
        "2026-01-04",
        3
    ),
    (
        300.00,
        "Consultation médicale",
        "expense",
        "2026-01-05",
        4
    ),
    (
        200.00,
        "Restaurant avec des amis",
        "expense",
        "2026-01-06",
        3
    ),
    (
        500.00,
        "Cours de programmation",
        "expense",
        "2026-01-07",
        2
    ),
    (
        8500.00,
        "Salaire mensuel",
        "income",
        "2026-02-01",
        5
    ),
    (
        350.00,
        "Achat de vêtements",
        "expense",
        "2026-02-02",
        4
    ),
    (
        180.00,
        "Carburant",
        "expense",
        "2026-02-03",
        2
    ),
    (
        600.00,
        "Courses alimentaires",
        "expense",
        "2026-02-04",
        1
    ),
    (
        1500.00,
        "Facture d'électricité et eau",
        "expense",
        "2026-02-05",
        3
    ),
    (
        1000.00,
        "Projet freelance",
        "income",
        "2026-02-10",
        5
    ),
    (
        250.00,
        "Achat de médicaments",
        "expense",
        "2026-02-12",
        4
    ),
    (
        400.00,
        "Sortie cinéma",
        "expense",
        "2026-02-15",
        1
    ),
    (
        8500.00,
        "Salaire mensuel",
        "income",
        "2026-03-01",
        5
    ),
    (
        700.00,
        "Courses du mois",
        "expense",
        "2026-03-03",
        1
    ),
    (
        150.00,
        "Transport en taxi",
        "expense",
        "2026-03-04",
        2
    ),
    (
        800.00,
        "Achat de livres",
        "expense",
        "2026-03-06",
        3
    ),
    (
        1200.00,
        "Achat d'un ordinateur",
        "expense",
        "2026-03-08",
        4
    ),
    (
        2000.00,
        "Travail freelance",
        "income",
        "2026-03-10",
        5
    ),
    (
        500.00,
        "Restaurant",
        "expense",
        "2026-03-12",
        5
    ),
    (
        8500.00,
        "Salaire mensuel",
        "income",
        "2026-04-01",
        5
    ),
    (
        2500.00,
        "Paiement du loyer",
        "expense",
        "2026-04-02",
        3
    ),
    (
        300.00,
        "Consultation médicale",
        "expense",
        "2026-04-04",
        4
    ),
    (
        900.00,
        "Courses alimentaires",
        "expense",
        "2026-04-06",
        1
    ),
    (
        2500.00,
        "Développement d'un site web freelance",
        "income",
        "2026-04-10",
        5
    ),
    (
        250.00,
        "Achat de chaussures",
        "expense",
        "2026-04-12",
        5
    ),
    (
        600.00,
        "Voyage et loisirs",
        "expense",
        "2026-04-15",
        5
    ),
    (
        8500.00,
        "Salaire mensuel",
        "income",
        "2026-05-01",
        5
    );

SELECT * FROM transactions;

-- update un ligne :

SELECT * FROM transactions WHERE id = 17 ;

UPDATE transactions SET type = 'income' WHERE id = 17 ;

-- delete un ligne :

DELETE FROM transactions WHERE id = 18 ;
