CREATE OR REPLACE FUNCTION check_and_update_prodotto_fisico()
RETURNS TRIGGER AS $$
BEGIN
    -- Controlla se la quantità da spedire è minore o uguale alla disponibilità del prodotto. Se si decrementa la disponibilità
    IF NEW.Quantita <= (SELECT Disponibilita FROM Prodotto_fisico WHERE ID = NEW.Prodotto) THEN
        UPDATE Prodotto_fisico
        SET Disponibilita = Disponibilita - NEW.Quantita
        WHERE ID = NEW.Prodotto;
    ELSE
        -- Se la quantità è maggiore della disponibilità, lancia un'eccezione
        RAISE EXCEPTION 'Quantità richiesta (%), maggiore della disponibilità (%) per il prodotto %', 
            NEW.Quantita, (SELECT Disponibilita FROM Prodotto_fisico WHERE ID = NEW.Prodotto), NEW.Prodotto;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Crea il trigger associato alla funzione
CREATE TRIGGER check_and_update_prodotto_fisico_trigger
BEFORE INSERT ON Spedito
FOR EACH ROW
EXECUTE FUNCTION check_and_update_prodotto_fisico();

/*
Il codice sopra essendo un trigger è una transazione, ciò assicura che
l'INSERT in Spedito e l'UPDATE in Prodotto_fisico avvvengano sempre insieme o non avvengano garantendo
la coerenza dei dati.
*/