-- Recherche et filtrage des transactions :

-- afficher toutes les transactions enregistrées : 
SELECT * FROM transactions ;

--  afficher uniquement les dépenses :
SELECT *
FROM transactions
    INNER JOIN categories on categories.id = transactions.category_id
WHERE categories.type = 0;

--  afficher uniquement les revenus :
SELECT *
FROM transactions
    INNER JOIN categories on categories.id = transactions.category_id
WHERE categories.type = 1;

-- les transactions dont le montant dépasse 500 DH :
SELECT * FROM transactions WHERE amount > 500;

-- les transactions effectuées entre deux dates :
SELECT * FROM transactions WHERE transaction_date BETWEEN "2026-02-15" AND "2026-03-10";

-- rechercher les transactions appartenant à une catégorie précise :
SELECT *
FROM transactions
WHERE category_id = 1;

-- rechercher les transactions dont la description contient un mot précis :
SELECT *
FROM transactions
WHERE description LIKE '%médicale%';

-- afficher les transactions triées par date ou par montant :
-- par date :
SELECT *
FROM transactions
ORDER BY transaction_date
-- par montant :
SELECT *
FROM transactions
ORDER BY amount;


--  afficher les 5 transactions ayant les montants les plus élevés.
SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 5 ;

SELECT *
FROM transactions
ORDER BY id DESC
LIMIT 5 ;