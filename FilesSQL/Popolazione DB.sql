--Popolazione tabella Produttore
INSERT INTO Produttore (PartitaIVA, Email, Telefono, Nome, CAP, Citta, Via, NumeroCivico) VALUES
('12345678901', 'info@azienda1.it', '3331112233', 'Azienda Uno S.p.A.', '00100', 'Roma', 'Via Roma', '1'),
('23456789012', 'contatti@azienda2.com', '3332223344', 'Azienda Due SRL', '20100', 'Milano', 'Corso Milano', '20'),
('34567890123', 'support@azienda3.org', '3333334455', 'Azienda Tre SNC', '30100', 'Venezia', 'Piazza San Marco', '5'),
('45678901234', 'vendite@azienda4.it', '3334445566', 'Azienda Quattro S.p.A.', '40100', 'Bologna', 'Via Rizzoli', '30'),
('56789012345', 'info@azienda5.com', '3335556677', 'Azienda Cinque SRL', '50100', 'Firenze', 'Via Calzaiuoli', '10');

--Popolazione tabella Magazzino
INSERT INTO Magazzino (CAP, Citta, Via, NumeroCivico, Telefono) VALUES
('66100', 'Chieti', 'Via Garibaldi', '10', '+390851234567'),
('65121', 'Pescara', 'Via Roma', '20', '+390852345678'),
('67100', 'L''Aquila', 'Corso Vittorio Emanuele', '30', '+390861234567');
--NB: L'inserimento di due magazzini vuoti è effettuato nel file Queries.sql

--Popolazione tabella Prodotto_fisico
--L'indirizzo del magazzino deve essere presente nella tabella Magazzino
INSERT INTO Prodotto_fisico (ID, Prezzo, Nome, Disponibilita, Dimensioni, Peso, Marca, Tipologia, CAP, Citta, Via, NumeroCivico, Produttore) VALUES
(1, 25.00, 'Crema Idratante', 100, '10x5x5 cm', 0.30, 'Nivea', 'Consumabile', '66100', 'Chieti', 'Via Garibaldi', '10', '12345678901'),
(2, 15.00, 'Shampoo Nutriente', 150, '20x7x7 cm', 0.50, 'Pantene', 'Consumabile', '65121', 'Pescara', 'Via Roma', '20', '34567890123'),
(3, 10.00, 'Balsamo per Capelli', 200, '20x7x7 cm', 0.50, 'Garnier', 'Consumabile', '67100', 'L''Aquila', 'Corso Vittorio Emanuele', '30', '45678901234'),
(4, 50.00, 'Integratore Proteico', 50, '15x10x10 cm', 1.00, 'MyProtein', 'Consumabile', '66100', 'Chieti', 'Via Garibaldi', '10', '56789012345'),
(5, 30.00, 'Crema Solare', 120, '12x5x5 cm', 0.40, 'Hawaiian Tropic', 'Consumabile', '65121', 'Pescara', 'Via Roma', '20', '12345678901'),
(6, 60.00, 'Tappetino Yoga', 80, '180x60x1 cm', 1.20, 'Liforme', 'Attrezzatura', '66100', 'Chieti', 'Via Garibaldi', '10', '23456789012'),
(7, 75.00, 'Bilancia Pesapersone', 60, '30x30x5 cm', 2.00, 'Beurer', 'Attrezzatura', '65121', 'Pescara', 'Via Roma', '20', '34567890123'),
(8, 20.00, 'Corda per Saltare', 100, '300x2x2 cm', 0.30, 'Reebok', 'Attrezzatura', '67100', 'L''Aquila', 'Corso Vittorio Emanuele', '30', '45678901234'),
(9, 100.00, 'Massaggiatore Elettrico', 40, '40x20x15 cm', 3.00, 'Naipo', 'Attrezzatura', '66100', 'Chieti', 'Via Garibaldi', '10', '56789012345'),
(10, 90.00, 'Pesi Regolabili', 30, '50x25x25 cm', 10.00, 'Bowflex', 'Attrezzatura', '65121', 'Pescara', 'Via Roma', '20', '12345678901');

--Popolazione tabella Cliente
INSERT INTO Cliente (CodiceFiscale, Nome, Cognome, DataNascita, Email, Telefono) VALUES
('RSSMRA85M01H501Z', 'Mario', 'Rossi', '1985-08-15', 'mario.rossi@example.com', '3331234567'),
('VRDLGI90D15A123B', 'Luigi', 'Verdi', '1990-04-05', 'luigi.verdi@example.com', '3332345678'),
('BNCFBA70A01C345C', 'Fabio', 'Bianchi', '1970-01-01', 'fabio.bianchi@example.com', '3333456789'),
('BLUMRC95M30F123D', 'Marco', 'Blu', '1995-11-30', 'marco.blu@example.com', '3334567890'),
('GLIMNN80L15L999E', 'Anna', 'Gialli', '1980-07-15', 'anna.gialli@example.com', '3335678901'),
('NRIMNL85T10H501F', 'Elena', 'Neri', '1985-12-10', 'elena.neri@example.com', '3336789012'),
('BBBRCC75C25G501G', 'Riccardo', 'Bruni', '1975-03-25', 'riccardo.bruni@example.com', '3337890123'),
('FRTVLL60A01L219H', 'Valli', 'Ferrari', '1960-01-01', 'valli.ferrari@example.com', '3338901234'),
('MRNSRA70M15M220I', 'Sara', 'Marini', '1970-08-15', 'sara.marini@example.com', '3339012345'),
('RZZMLN82T25E789J', 'Lina', 'Rizzo', '1982-12-25', 'lina.rizzo@example.com', '3330123456');

--Popolazione tabella Corriere
INSERT INTO Corriere (PartitaIVA, Nome, CostoTrasporto, CAP, Citta, Via, NumeroCivico) VALUES
('12345346354', 'DHL Express', 5.50, '67100', 'L''Aquila', 'Via del Corso', '15'),
('24383649012', 'FedEx', 5.75, '65121', 'Pescara', 'Viale Bovio', '20'),
('37423747883', 'UPS', 6.00, '66100', 'Chieti', 'Via Pescara', '25'),
('47427347725', 'TNT', 5.25, '64011', 'Alba Adriatica', 'Via Roma', '30'),
('58593754865', 'GLS', 6.10, '65015', 'Montesilvano', 'Corso Umberto I', '35');

--Popolazione tabella Mezzo
--Il campo appartenenza deve avere un valore fra quelli del campo PartitaIVA di Corriere
INSERT INTO Mezzo (Targa, Tipologia, Appartenenza) VALUES
('AB123CD', 'Furgone', '12345346354'),
('EF456GH', 'Camion', '24383649012'),
('IJ789KL', 'Furgone', '37423747883'),
('MN012OP', 'Moto', '47427347725'),
('QR345ST', 'Camion', '58593754865'),
('UV678WX', 'Furgone', '12345346354'),
('YZ901AB', 'Camion', '24383649012'),
('CD234EF', 'Furgone', '37423747883'),
('GH567IJ', 'Moto', '47427347725'),
('KL890MN', 'Camion', '58593754865');

--Popolazione tabella Spedizione
--Il campo dati Mezzo ha chiave esterna rispetto a Targa della tabella Mezzo
--Il campo dati Cliente ha chiave esterna rispetto a CodiceFiscale della tabella Cliente
INSERT INTO Spedizione (ID, DataConsegna, DataSpedizione, Mezzo, Cliente, CAP, Citta, Via, NumeroCivico) VALUES
(1, NULL, '2024-06-10', 'AB123CD', 'RSSMRA85M01H501Z', '67010', 'Scoppito', 'Via degli Ulivi', '12'),
(2, '2024-06-18', '2024-06-12', 'EF456GH', 'VRDLGI90D15A123B', '67062', 'Magliano de'' Marsi', 'Via della Pace', '34'),
(3, NULL, '2024-06-14', 'IJ789KL', 'BNCFBA70A01C345C', '66010', 'Fossacesia', 'Via della Marina', '56'),
(4, '2024-06-22', '2024-06-16', 'MN012OP', 'BLUMRC95M30F123D', '65010', 'Moscufo', 'Via Roma', '78'),
(5, NULL, '2024-06-19', 'QR345ST', 'GLIMNN80L15L999E', '64023', 'Mosciano Sant''Angelo', 'Corso Umberto I', '90'),
(6, '2024-06-28', '2024-06-22', 'UV678WX', 'NRIMNL85T10H501F', '65015', 'Montesilvano', 'Via Aldo Moro', '15'),
(7, '2024-07-01', '2024-06-25', 'YZ901AB', 'BBBRCC75C25G501G', '66020', 'Paglieta', 'Via Leonardo da Vinci', '17'),
(8, '2024-07-04', '2024-06-28', 'CD234EF', 'FRTVLL60A01L219H', '64026', 'Roseto degli Abruzzi', 'Via Nazionale', '19'),
(9, NULL, '2024-07-01', 'GH567IJ', 'MRNSRA70M15M220I', '66050', 'San Salvo', 'Via Madonna delle Grazie', '21'),
(10, '2024-07-10', '2024-07-04', 'KL890MN', 'RZZMLN82T25E789J', '67020', 'Barisciano', 'Via dei Marsi', '23');

--Popolazione tabella Spedito
-- Assicura che almeno una tupla esista per ogni valore possibile di Spedizione
INSERT INTO Spedito (Prodotto, Spedizione, Quantita) VALUES
(7, 7, 7),
(4, 4, 2),
(6, 6, 1),
(5, 5, 4),
(9, 9, 3),
(1, 1, 5),
(2, 2, 3),
(10, 10, 2),
(8, 8, 8),
(3, 3, 6),
(2, 9, 3),
(3, 10, 6),
(1, 8, 4),
(4, 1, 2),
(5, 2, 4); 

--Popolazione tabella Prodotto_digitale
INSERT INTO Prodotto_digitale (ID, Prezzo, Nome, Autore, TipoFile) VALUES
(1, 29.99, 'Corso di Yoga per Principianti', 'Maria Rossi', 'mp4'),
(2, 19.99, 'Guida alla Meditazione Mindfulness', 'Luca Bianchi', 'pdf'),
(3, 39.99, 'Allenamento HIIT Avanzato', 'Carla Verdi', 'mp4'),
(4, 24.99, 'Alimentazione Sana e Bilanciata', 'Giovanni Neri', 'pdf'),
(5, 34.99, 'Pilates per Tutti', 'Elena Ferrari', 'mp4'),
(6, 22.99, 'Tecniche di Respirazione per Ridurre lo Stress', 'Marco Gialli', 'pdf'),
(7, 49.99, 'Masterclass di Fitness', 'Francesca Blu', 'mp4'),
(8, 27.99, 'Introduzione all''Aromaterapia', 'Paolo Viola', 'pdf'),
(9, 44.99, 'Corso Completo di Bodybuilding', 'Giulia Rossa', 'mp4'),
(10, 18.99, 'Ebook di Ricette Vegetariane', 'Sara Marrone', 'pdf');

--Popolazione tabella Acquisto
--Il campo dati Prodotto_digitale ha chiave esterna rispetto a ID della tabella Prodotto_digitale
--Il campo dati Cliente ha chiave esterna rispetto a CodiceFiscale della tabella Cliente
INSERT INTO Acquisto (Prodotto_digitale, Cliente, Data) VALUES
(5, 'RSSMRA85M01H501Z', '2024-05-01'),
(3, 'VRDLGI90D15A123B', '2024-05-02'),
(8, 'BNCFBA70A01C345C', '2024-05-03'),
(1, 'BLUMRC95M30F123D', '2024-05-04'),
(7, 'GLIMNN80L15L999E', '2024-05-05'),
(2, 'NRIMNL85T10H501F', '2024-05-06'),
(6, 'BBBRCC75C25G501G', '2024-05-07'),
(10, 'FRTVLL60A01L219H', '2024-05-08'),
(4, 'MRNSRA70M15M220I', '2024-05-09'),
(9, 'RZZMLN82T25E789J', '2024-05-10'),
(2, 'VRDLGI90D15A123B', '2024-05-11'),
(5, 'BNCFBA70A01C345C', '2024-05-12'),
(7, 'BLUMRC95M30F123D', '2024-05-13'),
(10, 'GLIMNN80L15L999E', '2024-05-14'),
(3, 'NRIMNL85T10H501F', '2024-05-15'),
(1, 'BBBRCC75C25G501G', '2024-05-16'),
(9, 'FRTVLL60A01L219H', '2024-05-17'),
(4, 'MRNSRA70M15M220I', '2024-05-18'),
(6, 'RZZMLN82T25E789J', '2024-05-19'),
(8, 'RSSMRA85M01H501Z', '2024-05-20');

--Popolazione tabella Esperto

INSERT INTO Esperto (CodiceFiscale, Nome, Cognome, DataNascita, Email, Telefono, Settore, TitoloStudio) VALUES
('MRRMRO85M01H501Z', 'Matteo', 'Romano', '1985-09-20', 'matteo.romano@example.com', '3331112233', 'Nutrizione', 'Laurea in Scienze della Nutrizione'),
('LRVLGR90L15A123B', 'Lara', 'Verdi', '1990-04-10', 'lara.verdi@example.com', '3334455667', 'Fitness', 'Laurea in Scienze Motorie'),
('FBBFAB70A01C345C', 'Federica', 'Bianchi', '1970-01-20', 'federica.bianchi@example.com', '3337788990', 'Psicologia', 'Laurea in Psicologia'),
('GMMRMC95M30F123D', 'Giulia', 'Marrone', '1995-11-10', 'giulia.marrone@example.com', '3332233445', 'Yoga', 'Diploma di Istruttore Yoga'),
('NLLNNR80L15L999E', 'Nicola', 'Neri', '1980-07-20', 'nicola.neri@example.com', '3335566778', 'Meditazione', 'Certificazione in Mindfulness'),
('EEINEN85T10H501F', 'Eva', 'Neri', '1985-12-20', 'eva.neri@example.com', '3338899001', 'Nutrizione', 'Master in Dietetica e Nutrizione'),
('RRDRRC75C25G501G', 'Rita', 'Ricci', '1975-03-30', 'rita.ricci@example.com', '3331122334', 'Psicoterapia', 'Specializzazione in Psicoterapia Cognitivo-Comportamentale'),
('VVTVLF60A01L219H', 'Vincenzo', 'Valli', '1960-01-10', 'vincenzo.valli@example.com', '3334455667', 'Fitness', 'Certificazione Personal Trainer'),
('SMRMRA70M15M220I', 'Stefania', 'Marini', '1970-08-20', 'stefania.marini@example.com', '3337788990', 'Nutrizione', 'Corso di Dietetica e Nutrizione Applicata'),
('LLLNLR82T25E789J', 'Lorenzo', 'Lina', '1982-12-30', 'lorenzo.lina@example.com', '3332233445', 'Fitoterapia', 'Laurea in Fitoterapia');

--Popolazione tabella Abbonamento
--Il campo dati Esperto ha chiave esterna rispetto a CodiceFiscale della tabella Esperto

INSERT INTO Abbonamento (ID, Prezzo, Nome, Esperto) VALUES
(1, 59.99, 'Percorso Nutrizionale Personalizzato', 'MRRMRO85M01H501Z'),
(2, 49.99, 'Programma di Fitness Personalizzato', 'LRVLGR90L15A123B'),
(3, 39.99, 'Supporto Psicologico Online', 'FBBFAB70A01C345C'),
(4, 54.99, 'Corso Avanzato di Yoga', 'GMMRMC95M30F123D'),
(5, 29.99, 'Guida alla Meditazione Quotidiana', 'NLLNNR80L15L999E'),
(6, 49.99, 'Guida alla Salute Alimentare', 'EEINEN85T10H501F'),
(7, 44.99, 'Consulenza Psicologica Individuale', 'RRDRRC75C25G501G'),
(8, 59.99, 'Programma di Allenamento Intensivo', 'VVTVLF60A01L219H'),
(9, 34.99, 'Guida alla Dieta Equilibrata', 'SMRMRA70M15M220I'),
(10, 39.99, 'Fitoterapia per la Salute', 'LLLNLR82T25E789J'),
(11, 79.99, 'Corso di Functional Training', 'VVTVLF60A01L219H');

--Popolazione tabella Abbonato
--Il campo dati Abbonamento ha chiave esterna rispetto a ID della tabella Abbonamento
--Il campo dati Cliente ha chiave esterna rispetto a CodiceFiscale della tabella Cliente
INSERT INTO Abbonato (Abbonamento, Cliente, DataInizio, DataDisdetta, UltimoRinnovo, Tempo) VALUES
(5, 'GLIMNN80L15L999E', '2024-05-01', NULL, '2024-05-21', 20),
(3, 'BNCFBA70A01C345C', '2024-03-01', NULL, '2024-03-16', 15),
(9, 'MRNSRA70M15M220I', '2024-09-01', '2024-10-12', '2024-10-01', 30),
(1, 'RSSMRA85M01H501Z', '2024-01-01', NULL, '2024-01-31', 30),
(6, 'NRIMNL85T10H501F', '2024-06-01', NULL, '2024-07-31', 60),
(4, 'BLUMRC95M30F123D', '2024-04-01', NULL, '2025-03-27', 360),
(2, 'VRDLGI90D15A123B', '2024-02-01', '2024-08-04', '2024-07-31', 180),
(8, 'FRTVLL60A01L219H', '2024-08-01', NULL, '2024-08-16', 15),
(7, 'BBBRCC75C25G501G', '2024-07-01', NULL, '2024-08-30', 60),
(10, 'RZZMLN82T25E789J', '2024-10-01', NULL, '2024-10-21', 20);


















