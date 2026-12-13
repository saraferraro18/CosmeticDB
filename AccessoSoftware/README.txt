Il codice si trova nel file "interface.c". Per l'esecuzione su Windows esguire su terminale i comandi:
-   gcc interface.c fort.c -L dependencies\lib -lpq -o interface
-   .\interface.exe

Il codice esegue 10 query, 3 delle quali (7-8-9) sono delle view. Tuttavia il codice per la creazione 
delle view è comunque presente anche se commentato sotto alle query che le chiamano.

Per la stampa delle tabelle attraverso la funzione 'printQuery' ci siamo serviti di alcune funzioni 
della libreria fort, tuttavia è comunque presente una versione alternativa della funzione di stampa 
(printQuery) realizzata direttamente da noi in c e commentata all'interno del file "interface.c".