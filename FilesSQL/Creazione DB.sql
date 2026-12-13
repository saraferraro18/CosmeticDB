

CREATE TABLE Produttore (
	PartitaIVA CHAR(11) PRIMARY KEY,
	Email VARCHAR(50) NOT NULL,
	Telefono CHAR(15) NOT NULL,
	Nome VARCHAR(100) NOT NULL,
	CAP CHAR(5) NOT NULL,
    Citta VARCHAR(100) NOT NULL,
    Via VARCHAR(100) NOT NULL,
    NumeroCivico VARCHAR(10)  NOT NULL
);

CREATE TABLE Magazzino (
    CAP CHAR(5),
    Citta VARCHAR(100),
    Via VARCHAR(100),
    NumeroCivico VARCHAR(10),
    Telefono VARCHAR(15) NOT NULL,
    PRIMARY KEY (CAP, Citta, Via, NumeroCivico)
);

CREATE TABLE Prodotto_fisico (
    ID INT PRIMARY KEY,
    Prezzo DECIMAL(8, 2) NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Disponibilita INT NOT NULL,
    Dimensioni VARCHAR(50) NOT NULL,
    Peso DECIMAL(8, 2) NOT NULL,
    Marca VARCHAR(100) NOT NULL,
    Tipologia VARCHAR(20) NOT NULL,
    CAP CHAR(5) NOT NULL,
    Citta VARCHAR(100) NOT NULL,
    Via VARCHAR(100) NOT NULL,
    NumeroCivico VARCHAR(10) NOT NULL,
    Produttore CHAR(11) NOT NULL,
	CHECK (Tipologia IN ('Attrezzatura', 'Consumabile')),
    FOREIGN KEY (Produttore) REFERENCES Produttore(PartitaIVA) ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE Cliente (
    CodiceFiscale CHAR(16) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Cognome VARCHAR(100) NOT NULL,
    DataNascita DATE NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Telefono VARCHAR(15) NOT NULL
);

CREATE TABLE Corriere (
    PartitaIVA CHAR(11) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CostoTrasporto DECIMAL(8, 2) NOT NULL,
	CAP CHAR(5) NOT NULL,
    Citta VARCHAR(100) NOT NULL,
    Via VARCHAR(100) NOT NULL,
    NumeroCivico VARCHAR(10)  NOT NULL
);

CREATE TABLE Mezzo (
    Targa CHAR(7) PRIMARY KEY,
    Tipologia VARCHAR(100) NOT NULL,
    Appartenenza CHAR(11) NOT NULL,
    FOREIGN KEY (Appartenenza) REFERENCES Corriere(PartitaIVA) ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE Spedizione (
    ID INT PRIMARY KEY,
    DataConsegna DATE,
    DataSpedizione DATE NOT NULL,
    --Costo DECIMAL(8, 2) NOT NULL,
    Mezzo CHAR(7) NOT NULL,
    Cliente CHAR(16) NOT NULL,
    CAP CHAR(5) NOT NULL,
    Citta VARCHAR(100) NOT NULL,
    Via VARCHAR(100) NOT NULL,
    NumeroCivico VARCHAR(10) NOT NULL,
    FOREIGN KEY (Mezzo) REFERENCES Mezzo(Targa) ON DELETE NO ACTION ON UPDATE CASCADE,
    FOREIGN KEY (Cliente) REFERENCES Cliente(CodiceFiscale) ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE Spedito (
    Prodotto INT NOT NULL,
    Spedizione INT NOT NULL,
    Quantita INT NOT NULL,
    PRIMARY KEY (Prodotto, Spedizione),
    FOREIGN KEY (Prodotto) REFERENCES Prodotto_fisico(ID) ON DELETE NO ACTION ON UPDATE CASCADE,
    FOREIGN KEY (Spedizione) REFERENCES Spedizione(ID) ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE Prodotto_digitale (
    ID INT PRIMARY KEY,
    Prezzo DECIMAL(10, 2) NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Autore VARCHAR(100) NOT NULL,
    TipoFile VARCHAR(20) NOT NULL,
	CHECK (TipoFile IN ('pdf','mp4'))
);

CREATE TABLE Acquisto (
    Prodotto_digitale INT NOT NULL,
    Cliente CHAR(16) NOT NULL,
    --Quantita INT NOT NULL,
    Data DATE NOT NULL,
    PRIMARY KEY (Prodotto_digitale, Cliente, Data),
    FOREIGN KEY (Prodotto_digitale) REFERENCES Prodotto_digitale(ID) ON DELETE NO ACTION ON UPDATE CASCADE,
    FOREIGN KEY (Cliente) REFERENCES Cliente(CodiceFiscale) ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE Esperto (
    CodiceFiscale CHAR(16) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Cognome VARCHAR(100) NOT NULL,
    DataNascita DATE NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Telefono VARCHAR(15) NOT NULL,
    Settore VARCHAR(100) NOT NULL,
    TitoloStudio VARCHAR(100) NOT NULL
);

CREATE TABLE Abbonamento (
    ID INT PRIMARY KEY,
    Prezzo DECIMAL(10, 2) NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Esperto CHAR(16) NOT NULL,
    FOREIGN KEY (Esperto) REFERENCES Esperto(CodiceFiscale) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Abbonato (
    Abbonamento INT NOT NULL,
    Cliente CHAR(16) NOT NULL,
    DataInizio DATE NOT NULL,
    DataDisdetta DATE,
    UltimoRinnovo DATE NOT NULL,
    Tempo INT NOT NULL,
    PRIMARY KEY (Abbonamento, Cliente),
    FOREIGN KEY (Abbonamento) REFERENCES Abbonamento(ID) ON DELETE NO ACTION ON UPDATE CASCADE,
    FOREIGN KEY (Cliente) REFERENCES Cliente(CodiceFiscale) ON DELETE NO ACTION ON UPDATE CASCADE
);

--CREAZIONE VIEW SPESA TOT DI OGNI CLIENTE PER L'ACQUISTO DI PRODOTTI FISICI
CREATE VIEW SpesaClientiPF (CF,SpesaPF) AS 
	SELECT D.cliente,D.spesa_prodotti+CO.CostoTrasporto as spesa_PF
	FROM (
		SELECT S.ID,S.Cliente as cliente,S.Mezzo, SUM(SP.Quantita*PF.Prezzo) as spesa_prodotti
		FROM Spedizione AS S,  Spedito AS SP, Prodotto_fisico AS PF
		WHERE SP.Spedizione=S.ID AND PF.ID=SP.Prodotto
		GROUP BY S.ID,S.Cliente,S.Mezzo) AS D, 
		Mezzo AS M, 
		Corriere AS CO
	WHERE D.Mezzo=M.targa AND M.Appartenenza=CO.PartitaIVA;

-- CREAIONE VIEWSPESA TOT DI OGNI CLIENTE PER L'ACQUISTO DI PRODOTTI DIGITALI
CREATE VIEW SpesaClientiPD (CF,SpesaPD) AS
	SELECT AC.Cliente, SUM(PD.Prezzo)AS spesa_PD
	FROM Prodotto_digitale AS PD, Acquisto AS AC
	WHERE AC.Prodotto_digitale=PD.ID 	
	GROUP BY AC.Cliente;

--CREAZIONE VIEW SPESA TOT DI OGNI CLIENTE PER L'ACQUISTO DI ABBONAMENTI
CREATE VIEW SpesaClientiA (CF,SpesaA) AS 
	SELECT AB.Cliente, SUM(A.Prezzo)AS spesa_A
	FROM Abbonato AS AB, Abbonamento AS A
	WHERE AB.Abbonamento=A.ID 	
	GROUP BY AB.Cliente;

--CREAZIONE INDICI 
CREATE INDEX Idx_prodotto_fisico ON Prodotto_fisico USING hash(ID);
CREATE INDEX Idx_prodotto_digitale ON Prodotto_digitale USING hash(ID);
CREATE INDEX Idx_abbonamento ON Abbonamento USING hash(ID);

/*DROP TABLE Abbonato;
DROP TABLE Abbonamento;
DROP TABLE Esperto;
DROP TABLE Acquisto;
DROP TABLE Prodotto_digitale;
DROP TABLE Spedito;
DROP TABLE Spedizione;
DROP TABLE Mezzo;
DROP TABLE Corriere;
DROP TABLE Cliente;
DROP TABLE Prodotto_fisico;
DROP TABLE Magazzino;
DROP TABLE Produttore;
DROP TABLE Indirizzo;*/
