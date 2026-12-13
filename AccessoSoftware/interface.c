#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "fort.h"
#include "dependencies/include/libpq-fe.h"

void checkResults(PGresult *r, const PGconn *conn) {
    if(PQresultStatus(r) != PGRES_TUPLES_OK) {
        printf("I risultati sono errati: %s\n", PQerrorMessage(conn));
        PQclear(r);
        exit(1);
    }
}

// Il seguente codice esegue la stampa delle tabelle senza usare la libreria fort
/*void printQuery(PGresult *res) {
    int tuple = PQntuples(res);
    int campi = PQnfields(res);
    for (int i = 0; i < campi; i++) {
        printf("| %-20s ", PQfname(res, i));
    }
    printf("|\n");
    for (int i = 0; i < campi; i++) {
        printf("+----------------------");
    }
    printf("+\n");
    for (int i = 0; i < tuple; i++) {
        for (int j = 0; j < campi; j++) {
            printf("| %-20s ", PQgetvalue(res, i, j));
        }
        printf("|\n");
        for (int k = 0; k < campi; k++) {
            printf("+----------------------");
        }
        printf("+\n");
    }
}*/

// Stampa delle tabelle con libreria fort
void printQuery(PGresult *res) {
    int tuple = PQntuples(res);
    int campi = PQnfields(res);

    // Creazione tabella
    ft_table_t *table = ft_create_table();
    // Impostazione header della tabella
    ft_set_cell_prop(table, 0, FT_ANY_COLUMN, FT_CPROP_ROW_TYPE, FT_ROW_HEADER);

    //Riempimento header della tabella
    char **header = (char **)malloc(campi * sizeof(char *));
    for (int i = 0; i < campi; i++) {
        header[i] = strdup(PQfname(res, i));
    }
    ft_row_write_ln(table, campi, (const char **)header); 

    // Riempimento tabella
    for(int i = 0; i < tuple; i++) {
        //Crea e riempie separatamente ogni riga (tupla) della tabella
        char **line = (char **)malloc(campi * sizeof(char *));
        for(int j = 0; j < campi; j++) {
            line[j] = strdup(PQgetvalue(res,i,j));
        }
        ft_row_write_ln(table, campi, (const char **)line);
    }

    // Stampa tabella
    printf("%s\n", ft_to_string(table));                                          
    ft_destroy_table(table);  
}


int main () {

    // Definizione delle queries
    char* QUERY_1 = "SELECT D.ID, \n"
                    "       D.dataconsegna, \n"
                    "       D.dataspedizione, \n"
                    "       D.mezzo, \n"
                    "       D.cliente, \n"
                    "       D.CAP, \n"
                    "       D.citta, \n"
                    "       D.via, \n"
                    "       D.numerocivico, \n"
                    "       SUM(D.costoxprodotto) + F.costotrasporto AS costo\n"
                    "FROM (\n"
                    "    SELECT A.ID, \n"
                    "           A.dataconsegna, \n"
                    "           A.dataspedizione, \n"
                    "           A.mezzo, \n"
                    "           A.cliente, \n"
                    "           A.CAP, \n"
                    "           A.citta, \n"
                    "           A.via, \n"
                    "           A.numerocivico, \n"
                    "           B.quantita * C.prezzo AS costoxprodotto\n"
                    "    FROM Spedizione AS A, Spedito AS B, Prodotto_fisico AS C\n"
                    "    WHERE A.ID = B.Spedizione AND B.Prodotto = C.ID\n"
                    ") AS D, Mezzo AS E, Corriere AS F\n"
                    "WHERE D.mezzo = E.targa AND E.appartenenza = F.partitaIVA\n"
                    "GROUP BY D.ID, D.dataconsegna, D.dataspedizione, D.mezzo, D.cliente, D.CAP, D.citta, D.via, D.numerocivico, F.costotrasporto;\n";

    char* QUERY_2 = "SELECT E.codicefiscale, E.nome, E.cognome, E.settore, AVG(A.prezzo) AS media_prezzi\n"
                    "FROM Esperto AS E, Abbonamento AS A\n"
                    "WHERE E.codicefiscale = A.esperto\n"
                    "GROUP BY E.codicefiscale, E.nome, E.cognome, E.settore;\n";

    char* QUERY_3 = "SELECT A.nome, A.prezzo, E.nome || ' ' || E.cognome AS fornitore\n"
                    "FROM Abbonamento AS A JOIN Esperto AS E ON E.codicefiscale = A.esperto\n"
                    "UNION\n"
                    "SELECT nome, prezzo, autore AS fornitore\n"
                    "FROM Prodotto_digitale\n"
                    "UNION\n"
                    "SELECT A.nome, A.prezzo, B.nome AS fornitore\n"
                    "FROM prodotto_fisico AS A JOIN produttore AS B ON A.produttore = B.partitaIVA;\n";

    char* QUERY_4 = "SELECT M.CAP, M.citta, M.via, M.numerocivico, COALESCE(SUM(P.Disponibilita),0) AS TotProdotti\n"
                    "FROM Magazzino AS M LEFT JOIN Prodotto_fisico AS P ON\n"
                    "    M.CAP = P.CAP AND\n"
                    "    M.citta = P.citta AND\n"
                    "    M.via = P.via AND\n"
                    "    M.numerocivico = P.numerocivico\n"
                    "GROUP BY M.CAP, M.citta, M.via, M.numerocivico\n" \
                    "HAVING COALESCE(SUM(P.Disponibilita),0) >= $1::int";

    char* QUERY_5 = "SELECT nome, cognome, datanascita, email, telefono, cap, citta, via, numerocivico\n"
                    "FROM Cliente JOIN Spedizione ON codicefiscale = cliente\n"
                    "WHERE dataconsegna IS NULL;\n";

    char* QUERY_6 = "SELECT C.nome, COUNT(S.ID) AS num_spedizioni, SUM(costotrasporto) AS ricavo_totale\n"
                    "FROM Corriere AS C, Mezzo AS M, Spedizione AS S\n"
                    "WHERE C.partitaIVA = M.appartenenza AND M.targa = S.mezzo\n"
                    "GROUP BY C.nome\n"
                    "ORDER BY num_spedizioni DESC, ricavo_totale DESC;\n";

    char* QUERY_7 = "SELECT * FROM SpesaClientiPF;";
                    /*"CREATE VIEW SpesaClientiPF (CF, SpesaPF) AS \n"
                    "SELECT D.cliente, D.spesa_prodotti + CO.CostoTrasporto AS spesa_PF\n"
                    "FROM (\n"
                    "    SELECT S.ID, S.Cliente AS cliente, S.Mezzo, SUM(SP.Quantita * PF.Prezzo) AS spesa_prodotti\n"
                    "    FROM Spedizione AS S, Spedito AS SP, Prodotto_fisico AS PF\n"
                    "    WHERE SP.Spedizione = S.ID AND PF.ID = SP.Prodotto\n"
                    "    GROUP BY S.ID, S.Cliente, S.Mezzo\n"
                    ") AS D, Mezzo AS M, Corriere AS CO\n"
                    "WHERE D.Mezzo = M.targa AND M.Appartenenza = CO.PartitaIVA;\n";*/

    char* QUERY_8 = "SELECT * FROM SpesaClientiPD;";
                    /*"CREATE VIEW SpesaClientiPD (CF, SpesaPD) AS\n"
                    "SELECT AC.Cliente, SUM(PD.Prezzo) AS spesa_PD\n"
                    "FROM Prodotto_digitale AS PD, Acquisto AS AC\n"
                    "WHERE AC.Prodotto_digitale = PD.ID\n"
                    "GROUP BY AC.Cliente;\n";*/
                
    char* QUERY_9 = "SELECT * FROM SpesaClientiA;";
                    /*"CREATE VIEW SpesaClientiA (CF, SpesaA) AS \n"
                    "SELECT AB.Cliente, SUM(A.Prezzo) AS spesa_A\n"
                    "FROM Abbonato AS AB, Abbonamento AS A\n"
                    "WHERE AB.Abbonamento = A.ID\n"
                    "GROUP BY AB.Cliente;\n";*/

    char* QUERY_10 =    "SELECT C.CodiceFiscale, C.Nome, C.Cognome, SPF.SpesaPF + SPD.SpesaPD + SA.SpesaA AS Spesa_Totale\n"
                        "FROM Cliente AS C, SpesaClientiPF AS SPF, SpesaClientiPD AS SPD, SpesaClientiA AS SA\n"
                        "WHERE SPF.CF = C.CodiceFiscale AND SPD.CF = C.CodiceFiscale AND SA.CF = C.CodiceFiscale\n"
                        "ORDER BY Spesa_Totale DESC;\n";

    // Inserimento info di connessione
    char utente[50];
    char password[50];
    char db_name[50];
    char host[50];
    char porta[50];

    printf("Inserisci l'utente: ");
    scanf("%49s", utente);
    printf("Inserisci la password: ");
    scanf("%49s", password);
    printf("Inserisci il nome del database: ");
    scanf("%49s", db_name);
    printf("Inserisci l'host: ");
    scanf("%49s", host);
    printf("Inserisci la porta: ");
    scanf("%49s", porta);

    // Creazione stringa per la connessione
    char connectioninfo[250];
    sprintf(connectioninfo, "user=%s password=%s dbname=%s hostaddr=%s port=%s",
    utente, password, db_name, host, porta);
    printf("\n");   

    // Esecuzione cicilica delle query
    while(1) {

        // Stampa istruzioni utente delle query
        printf( "Scegli la query da eseguire:\n"
            "1. Stampa tutti i dati di ogni spedizione\n"
            "2. Stampa il prezzo medio degli abbonamenti forniti da ogni esperto\n"
            "3. Stampa il responsabile della realizzazione di ogni prodotto \n   (sia fisico che digitale che abbonamento)\n"
            "4. Stampa i magazzini che contengono n o piu' prodotti e la quantita'di prodotti\n"
            "5. Stampa nome, cognome, email, telefono, data di nascita e indirizzo \n   (di consegna) di ogni cliente in attesa della consegna di una spedizione\n"
            "6. Stampa i corrieri che hanno gestito il maggior numero di spedizioni,\n viene mostrato anche il totale ricavato\n"
            "7. Stampa la spesa totale di ogni cliente per l'acquisto di prodotti fisici\n"
            "8. Stampa la spesa totale di ogni cliente per l'acquisto di prodotti digitali\n"
            "9. Stampa la spesa totale di ogni cliente per l'acquisto di abbonamenti\n"
            "10. Stampa la spesa totale dei clienti\n");

        // Scelta della query da eseguire
        printf("\nInserisci il numero della query da eseguire: ");
        int choice;
        scanf("%d", &choice);
        printf("\n");

        // Creazione della connessione e successivo controllo dello stato della connessione
        PGconn* connection;
        connection = PQconnectdb(connectioninfo);
        if(PQstatus(connection) != CONNECTION_OK) {
            printf("Errore di connessione: %s\n", PQerrorMessage(connection));
            PQfinish(connection);
            exit(1);
        } else {
            // Esecuzione delle query scelta
            PGresult *r;
            switch(choice) {
                case 1:
                    r = PQexec(connection, QUERY_1);
                    break;
                case 2:
                    r = PQexec(connection, QUERY_2);
                    break;
                case 3:
                    r = PQexec(connection, QUERY_3);
                    break;
                case 4:
                    int min_disponibilita;
                    printf("Inserisci il valore della soglia (n): ");
                    scanf("%d", &min_disponibilita);

                    const char *paramValues[1];
                    char paramStr[12];
                    snprintf(paramStr, sizeof(paramStr), "%d", min_disponibilita);
                    paramValues[0] = paramStr;

                    r = PQexecParams(connection, QUERY_4, 1, NULL, paramValues, NULL, NULL, 0);
                    break;
                case 5:
                    r = PQexec(connection, QUERY_5);
                    break;
                case 6:
                    r = PQexec(connection, QUERY_6);
                    break;
                case 7:
                    r = PQexec(connection, QUERY_7);
                    break;
                case 8:
                    r = PQexec(connection, QUERY_8);
                    break;
                case 9:
                    r = PQexec(connection, QUERY_9);
                    break;
                case 10:
                    r = PQexec(connection, QUERY_10);
                    break;
                default:
                    printf("Valore inserito non valido!\n");
                    exit(1);
            }

            // Controllo del risultato della query
            checkResults(r, connection);
            // Stampa della query
            printQuery(r);
            PQclear(r);
            PQfinish(connection);

            // Controllo per l'esecuzione di una nuova query
            char rep[2];
            do {
                printf("Vuoi eseguire un'altra query? (y/n): ");
                scanf("%1s", rep);
            } while (strcmp(rep, "y") != 0 && strcmp(rep, "n") != 0);

            if (strcmp(rep, "n") == 0) {
                break;
            }
        }
    }
}