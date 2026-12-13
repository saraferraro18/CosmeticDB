--Stampa tutti i dati relativi alle spedizioni
SELECT 	D.ID, 
		D.dataconsegna, 
		D.dataspedizione, 
		D.mezzo, 
		D.cliente, 
		D.CAP, 
		D.citta, 
		D.via, 
		D.numerocivico, 
		SUM(D.costoxprodotto) + F.costotrasporto AS costo
FROM (
	SELECT 	A.ID, 
			A.dataconsegna, 
			A.dataspedizione, 
			A.mezzo, 
			A.cliente, 
			A.CAP, A.citta, 
			A.via, 
			A.numerocivico, 
			B.quantita * C.prezzo AS costoxprodotto
	FROM Spedizione AS A, Spedito AS B, Prodotto_fisico AS C
	WHERE A.ID = B.Spedizione AND B.Prodotto = C.ID
) as D, Mezzo as E, Corriere AS F
WHERE D.mezzo = E.targa AND E.appartenenza = F.partitaIVA
GROUP BY (D.ID, D.dataconsegna, D.dataspedizione, D.mezzo, D.cliente, D.cap, D.citta, D.via, D.numerocivico, F.costotrasporto);

--Stampa il prezzo medio degli abbonamenti forniti da ogni esperto
SELECT E.codicefiscale, E.nome, E.cognome, E.settore, AVG(A.prezzo) AS media_prezzi
FROM Esperto AS E, Abbonamento AS A 
WHERE E.codicefiscale = A.esperto
GROUP BY (E.codicefiscale, E.nome, E.cognome, E.settore);

--Stampa il nome, il prezzo e il produttore/autore/eseperto di tutti i prodotti (abbonamenti, prodotti digitali, prodotti fisici)
SELECT A.nome, A.prezzo, E.nome || ' ' || E.cognome AS fornitore
FROM Abbonamento AS A JOIN Esperto AS E ON E.codicefiscale = A.esperto
	UNION
SELECT nome, prezzo, autore AS fornitore
FROM Prodotto_digitale
	UNION
SELECT A.nome, A.prezzo, B.nome AS fornitore
FROM prodotto_fisico AS A JOIN produttore as B ON A.produttore = B.partitaIVA;

--Inserimento due magazzini (vuoti)
INSERT INTO Magazzino(CAP,Citta,Via,NumeroCivico,Telefono) VALUES
('64026', 'Roseto degli Abruzzi', 'Via Lombardia', '22', '+390859000000'),
('67051', 'Avezzano', 'Via XV Settembre', '8', '+390863000000');

--Stampa il numero di prodotti in ogni magazzino viene utilizzata la funzione COALESCE che sostituisce i valori NULL(presenti quando il magazzino è vuoto) con 0
SELECT M.CAP, M.citta, M.via, M.numerocivico, COALESCE(SUM(P.Disponibilita),0) AS TotProdotti
FROM Magazzino AS M LEFT JOIN Prodotto_fisico AS P ON
		M.CAP = P.CAP AND 
		M.citta = P.citta AND 
		M.via = P.via AND 
		M.numerocivico = P.numerocivico
GROUP BY (M.CAP, M.citta, M.via, M.numerocivico)
HAVING COALESCE(SUM(P.Disponibilita),0) >= 0;


--Stampa nome, cognome, email, telefono, data di nascita e indirizzo (di consegna) di ogni cliente in attesa della consegna di una spedizione
SELECT nome, cognome, datanascita, email, telefono, cap, citta, via, numerocivico
FROM Cliente JOIN Spedizione ON codicefiscale = cliente
WHERE dataconsegna IS NULL;


--Stampa i corrieri che hanno gestito il maggior numero di spedizioni, viene mostrato anche il totale ricavato 
SELECT C.nome, COUNT(S.ID) AS num_spedizioni, SUM(costotrasporto) as ricavo_totale
FROM Corriere AS C, Mezzo AS M, Spedizione as S
WHERE C.partitaIVA = M.appartenenza AND M.targa = S.mezzo
GROUP BY C.nome
ORDER BY num_spedizioni DESC, ricavo_totale DESC;


--SPESA TOT DI OGNI CLIENTE PER L'ACQUISTO DI PRODOTTI FISICI
/*CREATE VIEW SpesaClientiPF (CF,SpesaPF) AS 
	SELECT D.cliente,D.spesa_prodotti+CO.CostoTrasporto as spesa_PF
	FROM (
		SELECT S.ID,S.Cliente as cliente,S.Mezzo, SUM(SP.Quantita*PF.Prezzo) as spesa_prodotti
		FROM Spedizione AS S,  Spedito AS SP, Prodotto_fisico AS PF
		WHERE SP.Spedizione=S.ID AND PF.ID=SP.Prodotto
		GROUP BY S.ID,S.Cliente,S.Mezzo) AS D, 
		Mezzo AS M, 
		Corriere AS CO
	WHERE D.Mezzo=M.targa AND M.Appartenenza=CO.PartitaIVA;*/
SELECT * FROM SpesaClientiA;

--SPESA TOT DI OGNI CLIENTE PER L'ACQUISTO DI PRODOTTI DIGITALI
/*CREATE VIEW SpesaClientiPD (CF,SpesaPD) AS
	SELECT AC.Cliente, SUM(PD.Prezzo)AS spesa_PD
	FROM Prodotto_digitale AS PD, Acquisto AS AC
	WHERE AC.Prodotto_digitale=PD.ID 	
	GROUP BY AC.Cliente;*/
SELECT * FROM SpesaClientiPD;

--SPESA TOT DI OGNI CLIENTE PER L'ACQUISTO DI ABBONAMENTI
/*CREATE VIEW SpesaClientiA (CF,SpesaA) AS 
	SELECT AB.Cliente, SUM(A.Prezzo)AS spesa_A
	FROM Abbonato AS AB, Abbonamento AS A
	WHERE AB.Abbonamento=A.ID 	
	GROUP BY AB.Cliente;*/
SELECT * FROM SpesaClientiA;

--SPESA TOT CLIENTI
SELECT C.CodiceFiscale,C.Nome,C.Cognome,SPF.SpesaPF+SPD.SpesaPD+SA.SpesaA AS Spesa_Totale
FROM Cliente AS C, SpesaClientiPF AS SPF, SpesaClientiPD AS SPD, SpesaClientiA AS SA
WHERE SPF.CF=C.CodiceFiscale AND SPD.CF=C.CodiceFiscale AND SA.CF=C.CodiceFiscale
ORDER BY Spesa_Totale DESC;

