# Raccolta Esercizi SQL — Portfolio

Questa repository raccoglie una serie di query SQL commentate che coprono scenari comuni di analisi dati, aggregazione condizionale, manipolazione di stringhe e operazioni DML (Data Manipulation Language).

Le query derivano da esercizi guidati svolti senza includere i database originali né gli script di creazione delle tabelle (`CREATE TABLE`). Ogni query è accompagnata da commenti esplicativi sull'obiettivo e sulle logiche applicate per renderla immediatamente leggibile.

# Struttura del progetto
EserciziSQL.SQL — File unico contenente le query numerate, formattate e commentate.

# Dialetto SQL di riferimento
* **PostgreSQL** (in particolare per la sintassi `UPDATE ... FROM` e la gestione di `SUBSTRING`/`ROUND`).

# Competenze e concetti applicati
* **Aggregazione condizionale:** `COUNT(CASE WHEN ... THEN ... END)` e `CASE WHEN` per classificare i dati in fasce.
* **Join e raggruppamenti:** `JOIN`, `GROUP BY` multi-colonna e `COUNT(DISTINCT ...)`.
* **Pulizia e formattazione testo:** `SUBSTRING`, `COALESCE`, concatenazione (`||`) e `ROUND`.
* **Operazioni DML:** `UPDATE ... FROM`, ripristino valori di `DEFAULT` e popolamento tabelle aggregate con `INSERT INTO ... SELECT`.
