# Instalarea jocurilor pe cardul SD al consolei SF3500

Acest ghid este pentru adăugarea jocurilor din TreeFrogUI Ports Collection. **Nu este un ghid de instalare a firmware-ului TreeFrogUI.**

## Condiții

- Consola trebuie să folosească deja TreeFrogUI și să aibă meniul **Games → Ports**.
- Ai nevoie de un calculator pentru descărcarea și extragerea arhivelor.
- Înainte de orice modificare, fă o copie a întregului card SD.

Dacă SF3500 folosește încă meniul original, oprește-te aici și urmează mai întâi [ghidul oficial de instalare TreeFrogUI](https://github.com/tzubertowski/TreeFrogUI/blob/main/install.md). Instalarea firmware-ului poate presupune formatarea cardului și înlocuirea sistemului de pe el. Nu o confunda cu instalarea simplă a porturilor.

## Varianta simplă — instalare manuală

1. Deschide [ultima versiune Ports Collection](https://github.com/tzubertowski/TreeFrogUI_PortsCollection/releases/latest).
2. Descarcă arhiva **TreeFrogUI-Ports-standalone.zip** pentru jocurile fără date suplimentare.
3. Opțional, descarcă și **TreeFrogUI-Ports-requiring-game-data.zip** pentru porturile care au nevoie de fișiere din jocurile originale.
4. Oprește consola și scoate cardul SD. Conectează-l la calculator.
5. Deschide cardul SD și identifică directorul principal (rădăcina cardului). Acolo se află de obicei directoare precum `roms` și `cubegm`.
6. Extrage arhiva direct în rădăcina cardului SD. Nu o extrage în interiorul directorului `roms` și nu crea încă un director intermediar.
7. Dacă ai descărcat ambele arhive, extrage-le pe amândouă în aceeași rădăcină a cardului.
8. Verifică să existe directorul `roms/ports/` și fișierele lansatoare `.sh`.
9. Folosește funcția de ejectare sigură, pune cardul în consolă și pornește-o.
10. Deschide **Games → Ports** și selectează jocul.

## Fișierele pentru jocurile care cer date

Porturile care necesită date suplimentare afișează un ecran de ajutor dacă fișierele lipsesc. Urmează ghidul specific jocului din [catalog](CATALOG.md). Nu redenumi fișierele decât dacă ghidul oficial spune explicit acest lucru.

Exemple:
- Quake: fișiere în `roms/ports/quake/id1/`.
- Quake II: fișiere în `roms/ports/quake2/baseq2/`.
- OpenLara: fișierele `.PHD` în `roms/ports/openlara/`.
- Diablo 1: `DIABDAT.MPQ` în `roms/ports/diablo/`.

Folosește doar date de joc obținute legal. Arhivele de porturi nu includ automat jocurile comerciale originale.

## Varianta automată pe Windows

În repository există scriptul [install-ports-windows.ps1](tools/install-ports-windows.ps1). Acesta descarcă arhiva oficială curentă și o extrage în rădăcina cardului SD pe care o selectezi. Citește scriptul înainte de rulare și selectează cu atenție litera cardului.

## Dacă jocurile nu apar

- Confirmă că arhiva a fost extrasă în rădăcina cardului, nu într-un director suplimentar.
- Confirmă că TreeFrogUI pornește corect și că există secțiunea **Games → Ports**.
- Verifică dacă portul ales este în arhiva potrivită: standalone sau requiring game data.
- Reia instrucțiunile specifice jocului pentru fișierele lipsă.

## Ce nu trebuie făcut

- Nu formata cardul pentru simpla adăugare a porturilor.
- Nu șterge directoarele existente ale sistemului.
- Nu copia arhiva ZIP ca atare pe card și nu o redenumi în `roms`.
- Nu amesteca executabile descărcate din versiuni diferite.
