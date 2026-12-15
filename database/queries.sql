---- Recherche et filtrage des transactions :
-- afficher toutes les transactions enregistrées : 
SELECT *
FROM transactions;
--  afficher uniquement les dépenses :
SELECT *
FROM transactions
WHERE type = "income";

--  afficher uniquement les revenus :
SELECT *
FROM transactions
WHERE type = "expense";

-- les transactions dont le montant dépasse 500 DH :
SELECT *
FROM transactions
WHERE amount > 500;

-- les transactions effectuées entre deux dates :
SELECT *
FROM transactions
WHERE transaction_date BETWEEN "2026-02-15" AND "2026-03-10";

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
LIMIT 5;

-- afficher les 10 dernières transactions enregistrées :
SELECT *
FROM transactions
ORDER BY id DESC
LIMIT 10;

---- Calculs et statistiques financières :

--  le total des revenus :
SELECT SUM(amount) AS total_revenus
FROM transactions
WHERE type = "income";

--   le total des dépenses :
SELECT SUM(amount) AS total_depenses
FROM transactions
WHERE type = "expense";

--   le solde actuel (revenus - dépenses) :
SELECT  SUM(
        CASE
            WHEN type = 'income' THEN amount
            WHEN type = 'expense' THEN -amount
            ELSE 0
        END
    ) AS solde_actuel
FROM transactions;

--  le nombre total de transaction :
SELECT COUNT(*) AS total_transaction
FROM transactions ;

-- le montant moyen des dépenses :
SELECT SUM(amount) div COUNT(*) AS moyen_depenses
FROM transactions
WHERE type = "expense";

-- identifier la dépense la plus élevée :
SELECT MAX(amount) AS max_depense
FROM transactions
WHERE type = "expense";

-- identifier la dépense la moins élevée :
SELECT MIN(amount) AS max_depense
FROM transactions
WHERE type = "expense";

--  calculer le montant total des dépenses effectuées pendant un mois précis : 
SELECT SUM(amount) AS mount_this_depences
FROM transactions
WHERE type = "expense" AND transaction_date BETWEEN "2026-02-01" AND "2026-02-28";

--  le montant total des revenus effectués pendant un mois précis :
SELECT SUM(amount) AS mount_this_depences
FROM transactions
WHERE type = "income" AND transaction_date BETWEEN "2026-02-01" AND "2026-02-28";