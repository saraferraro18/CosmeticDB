Per la corretta build e popolazione del database, eseguire i file della cartella nel seguente ordine:


1. Creazione DB.sql
2. Trigger check e update prodotto_fisico.sql
3. Popolazione DB.sql


I file sono stati tenuti separati per chiarezza nella suddivisione delle varie fasi implementative seguite.


NOTA: il file 'Trigger check e update prodotto_fisico.sql' genera un TRIGGER per garantire che l'inserimento di una Quantita di prodotto spedito in Spedito avvenga solo se la Disponibilita di prodotti è sufficientemenet elevata. Subito dopo il check si effettua anche l'UPDATE della Disponibilita (residua) in Prodotto_fisico.