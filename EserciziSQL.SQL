-- =====================================================================
-- 01. Segmentazione QI per filiale
-- Obiettivo: contare le persone per fascia di QI in ciascuna filiale.
-- Fasce: < 149 | 149-152 (inclusi) | > 152
-- =====================================================================
SELECT
  f.id,
  f.paese,
  f.citta,
  COUNT(CASE WHEN p.qi < 149 THEN p.id END)              AS conteggio_alti,
  COUNT(CASE WHEN p.qi BETWEEN 149 AND 152 THEN p.id END) AS conteggio_molto_alti,
  COUNT(CASE WHEN p.qi > 152 THEN p.id END)              AS conteggio_altissimi
FROM filiali AS f
JOIN persone AS p
  ON p.id_filiale = f.id
GROUP BY
  f.id,
  f.paese,
  f.citta;


-- =====================================================================
-- 02. Anonimizzazione profili Mensa
-- Obiettivo: generare una frase con iniziali, città e peso arrotondato
--            (secondo nome opzionale -> stringa vuota).
-- Nota: in PostgreSQL/SQL standard verifica ROUND(p.peso::numeric, 0)
--       se il motore richiede il numero di decimali.
-- =====================================================================
SELECT
  SUBSTRING(p.nome FROM 1 FOR 1)
    || COALESCE(SUBSTRING(p.secondo_nome FROM 1 FOR 1), '')
    || SUBSTRING(p.cognome FROM 1 FOR 1)
    || ' vive a '
    || f.citta
    || ' e pesa '
    || ROUND(p.peso)
    || ' chilogrammi.' AS frase
FROM persone AS p
JOIN filiali AS f
  ON p.id_filiale = f.id;


-- =====================================================================
-- 03. Popolarità corsi di laurea
-- Obiettivo: classificare come 'alto' (>= 5 candidati distinti) o 'basso'.
-- =====================================================================
SELECT
  c.denominazione,
  CASE
    WHEN COUNT(DISTINCT d.id_candidato) >= 5 THEN 'alto'
    ELSE 'basso'
  END AS popolarita
FROM corsi AS c
JOIN domande_di_ammissione AS d
  ON c.id = d.id_corso
GROUP BY
  c.denominazione;


-- =====================================================================
-- 04. Livello di soddisfazione dei laureati
-- Obiettivo: mappare soddisfazione_del_laureato in 3 fasce qualitative.
-- =====================================================================
SELECT
  denominazione,
  CASE
    WHEN soddisfazione_del_laureato > 80 THEN 'soddisfatto'
    WHEN soddisfazione_del_laureato > 50 THEN 'moderatamente soddisfatto'
    ELSE 'non soddisfatto'
  END AS livello_di_soddisfazione
FROM corsi;


-- =====================================================================
-- 05. Aggiornamento adozione animale (DML)
-- Obiettivo: sostituire l'adozione di una 'rana' con id_animale = 2.
-- Nota: sintassi PostgreSQL (UPDATE ... FROM).
-- =====================================================================
UPDATE persone_che_adottano AS p
SET id_animale = 2
FROM animali AS a
WHERE a.id = p.id_animale
  AND a.specie = 'rana';


-- =====================================================================
-- 06. Ripristino valore di default e foto autore (DML)
-- Obiettivo: impostare attivo al DEFAULT e aggiornare foto per id = 3.
-- =====================================================================
UPDATE autori
SET
  attivo = DEFAULT,
  foto   = 'imgs/alan3.jpg'
WHERE id = 3;


-- =====================================================================
-- 07. Inserimento medie esami per materia (DML / INSERT-SELECT)
-- Obiettivo: popolare media_punteggi_esami con le medie di scritto/orale.
-- Nota: se la colonna di destinazione è DECIMAL(4,2), valuta il CAST
--       esplicito delle medie per evitare troncamenti inattesi.
-- =====================================================================
INSERT INTO media_punteggi_esami (
  materia,
  punteggio_medio_esami_scritti,
  punteggio_medio_esami_orali
)
SELECT
  materia,
  AVG(punteggio_esame_scritto),
  AVG(punteggio_esame_orale)
FROM esami
GROUP BY
  materia;
