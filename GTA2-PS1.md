# GTA 2 pe SF3500 prin PlayStation 1

**GTA 2 nu este unul dintre cele 48 de porturi din Ports Collection.** Se poate încerca separat prin emulatorul PlayStation 1 inclus în TreeFrogUI.

TreeFrogUI folosește PCSX4ALL în mod implicit pentru directorul `roms/ps1/`. Compatibilitatea și viteza GTA 2 trebuie verificate direct pe consola ta; acest ghid nu garantează un anumit număr de cadre pe secundă.

## Fișiere necesare

Ai nevoie de:
- o imagine de disc PlayStation 1 a jocului GTA 2, obținută legal;
- un BIOS PlayStation 1 extras dintr-o consolă proprie. Ghidul TreeFrogUI indică un fișier BIOS valid de 512 KiB.

Nu descărca BIOS-uri sau copii ale jocului din surse neautorizate.

## Copiere pe cardul SD

1. Oprește consola și conectează cardul SD la calculator.
2. În directorul `roms/ps1/`, copiază imaginea jocului.
3. Dacă ai un set BIN/CUE, păstrează împreună fișierul `.cue` și toate fișierele `.bin` pe care acesta le menționează. Nu redenumi fișierele fără să modifici și referințele din CUE.
4. Copiază BIOS-ul PS1 în `cubegm/bios/`.

Exemplu de structură:

```text
SD:/
├── cubegm/
│   └── bios/
│       └── scph5501.bin
└── roms/
    └── ps1/
        ├── GTA2.cue
        └── GTA2.bin
```

Numele BIOS-ului din exemplu este orientativ; folosește un BIOS propriu valid de 512 KiB. PCSX4ALL detectează automat BIOS-uri PS1 valide din `cubegm/bios/`.

## Pornire

1. Pune cardul în SF3500 și pornește consola.
2. Deschide categoria PlayStation / PS1.
3. Selectează imaginea GTA 2 (pentru setul BIN/CUE, selectează fișierul CUE).
4. Lasă opțiunea de emulator pe **Default (auto)** pentru a folosi PCSX4ALL.

Dacă ai atribuit anterior alt emulator jocului, evidențiază jocul, apasă **SELECT** și alege **Default (auto)**.

## Dacă jocul nu pornește corect

- Confirmă că fișierul CUE indică numele corect al fișierelor BIN.
- Păstrează toate piesele BIN dintr-o imagine multi-track în același director.
- Verifică dacă BIOS-ul este prezent în `cubegm/bios/` și are dimensiunea de 512 KiB.
- Testează mai întâi dacă un alt joc PS1 pornește, pentru a separa o problemă de configurare de una a imaginii GTA 2.

Ghidul oficial TreeFrogUI pentru PS1: [PlayStation 1 setup](https://github.com/tzubertowski/TreeFrogUI/blob/main/docs/cores/ps1.md).

**Notă:** acest repository nu include imaginea GTA 2 sau BIOS-ul. Conține doar instrucțiuni pentru fișierele utilizatorului.
