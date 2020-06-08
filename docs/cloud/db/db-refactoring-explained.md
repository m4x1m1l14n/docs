# DB refactoring explained

### Audit



## Geofences
![DB_refactoring_Geofences](images/DB_refactoring_Geofences.jpg)

## Groups
![DB_refactoring_Groups](images/DB_refactoring_Groups.jpg)

## Sessions
![DB_refactoring_Sessions](images/DB_refactoring_Sessions.jpg)

Data z tabulky sessions sa mazat nebudu, tabulka ako taka je samotny audit.
Ale…
Asi najviac zaznamov bude obsahovat tato tabulka. Z tejto tabulky sa ziskavaju aktivne sessny pre token pri operacii sync. 
•	Tato operacia sa vola pri kazdom reconnecte tokenu na server , teda pomerne casto.
•	Naviac requestuje sa pre kazdu organizaciu usera
Vela requestov nad vela datami = performance problem.
Uvazujem teda ze by sme data rozdelili do dvoch tabuliek, aktivne a historicke. Presun tychto dat bude sice nieco stat, ale je to operacia, ktora sa deje v pozadi pri reportovani, takze user na to cakat nemusi ale ako benefit budeme mat malu tabulku cisto aktivnych sessions, nad ktorymi sa da robit uz rychlo queries.
Pri mazani usera sa bude musiet prehodit zavyslost na “zmazany user”, 
OTAZKA: preto by mozno nebolo odveci ukladat ku sessne naviac aspon meno a priezvisko ?
