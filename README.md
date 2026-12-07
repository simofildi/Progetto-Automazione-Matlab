# Kit Telefono + MATLAB + riconoscimento di oggetti

Il kit vi dà due componenti pronti: il **collegamento tra telefono e PC** e il **riconoscimento di oggetti** con una rete YOLOE. Tutto il resto, in MATLAB e in Simulink, lo costruite voi.

```mermaid
flowchart LR
    T["Telefono<br/>browser, nessuna app"] -- foto --> CT["Componente Telefono<br/>(pronto)"]
    CT -- esito --> T
    CT <--> P["Il vostro programma<br/>MATLAB o Simulink"]
    P -- immagine --> R["Componente Riconoscitore<br/>(pronto)"]
    R -- oggetti trovati --> P
```

## Da dove iniziare

1. **Scaricate il kit**: pulsante verde **Code → Download ZIP**, poi estraete lo zip in una vostra cartella.
2. In MATLAB aprite **`INIZIA_QUI.m`** e premete **Run**: controlla il PC.
3. Aprite **`PROVA_SIMULINK.slx`** (oppure **`PROVA_MATLAB.m`** e premete Run), inquadrate il QR code con il telefono e premete **Apri la fotocamera**.

La guida completa è qui sotto, ed è anche nel file [`GUIDA.pdf`](GUIDA.pdf).

## Cosa c'è nel kit

| Nella cartella del kit | Cos'è | Cosa ci fate |
| --- | --- | --- |
| `README.md`, `GUIDA.pdf` | Questa guida | La leggete |
| `INIZIA_QUI.m` | Controlla che il PC sia pronto | Lo eseguite una volta |
| `PROVA_MATLAB.m` | Esempio completo in MATLAB | Lo provate, poi lo copiate in `il_mio_progetto` |
| `PROVA_SIMULINK.slx` | Esempio completo in Simulink, con i tre blocchi già collegati | Lo provate, poi lo copiate in `il_mio_progetto` |
| `blocchi_telefono.slx` | La libreria dei tre blocchi Simulink | Trascinate i blocchi nei vostri modelli |
| `ACQUISISCI_DATI.m`, `ETICHETTA_FOTO.m` | Foto dal telefono e riquadri, per insegnare oggetti nuovi | Li usate quando la rete non conosce un oggetto |
| `il_mio_progetto/` | **La vostra cartella** | Salvate qui tutti i vostri file |
| `modelli/` | I modelli: `oggetti`, `frutta`, `bottiglie` e quelli che create voi | Scegliete quale usare |
| `componenti/` | Il "motore": collegamento con il telefono, Riconoscitore, funzioni dei blocchi | **Non si modifica** |

## Passo 0 – Preparare il PC (10 minuti)

1. Estraete il kit in una vostra cartella.
2. In MATLAB aprite `INIZIA_QUI.m` e premete **Run**.
3. Se compare **TUTTO PRONTO** passate al Passo 1. Altrimenti risolvete le righe **[!!]** con questa tabella.

| Messaggio [!!] | Cosa fare |
| --- | --- |
| MATLAB troppo vecchio | Serve R2026b o più recente (Home → Help → Check for Updates). Sui Mac con processore Intel basta R2023b |
| Manca Simulink, Image Processing Toolbox o Deep Learning Toolbox | **Home → Add-Ons → Get Add-Ons**, cercate il nome e installatelo |
| Il riconoscimento non parte | Controllate che la cartella `modelli` contenga oggetti, frutta e bottiglie |
| Il PC non è collegato a nessuna rete | Collegate il PC al Wi-Fi |
| Java non trovato | **MATLAB R2026a o più recente:** installate il pacchetto gratuito [MATLAB Support for OpenJDK](https://www.mathworks.com/matlabcentral/fileexchange/180823-matlab-support-for-openjdk) (pulsante **Download**, poi doppio clic sul file scaricato). **MATLAB R2025b o precedente** (o se il pacchetto risulta "unavailable"): installate [Amazon Corretto 11](https://docs.aws.amazon.com/corretto/latest/corretto-11-ug/downloads-list.html) (su Mac M1/M2/M3 il `.pkg` aarch64). Poi riavviate MATLAB. Se Java manca ancora, in MATLAB scrivete `jenv('/Library/Java/JavaVirtualMachines/amazon-corretto-11.jdk/Contents/Home')` e riavviate |
| Mac con processore Intel (MATLAB fermo a R2025b) | Non dovete fare niente: su questi Mac il kit usa da solo una versione della rete fatta apposta, un po' più lenta |

Non serve Python né altro da installare: la rete YOLOE gira dentro MATLAB con Deep Learning Toolbox, che fa parte della licenza della scuola. I tre modelli di partenza sono già nel kit; gli altri li create voi (vedete "Insegnare oggetti nuovi").

## Passo 1 – Collegare il telefono (5 minuti)

Il telefono non installa niente: usa il browser (Safari su iPhone, Chrome su Android).

1. In MATLAB aprite `PROVA_MATLAB.m` e premete **Run**. Si apre una finestra con un **QR code**.
2. Collegate il telefono alla **stessa rete Wi-Fi** del PC (la cosa più semplice: il PC collegato all'hotspot del telefono).
3. Inquadrate il QR code con la fotocamera del telefono e aprite il link.
4. Il telefono avvisa che la connessione non è privata: è normale, il certificato lo crea il vostro PC.
   - iPhone: **Mostra dettagli → visita il sito web**.
   - Android: **Avanzate → Procedi**.
5. Se il PC chiede di consentire a MATLAB le connessioni in entrata, rispondete **Consenti**. Su Windows spuntate anche "reti pubbliche".
6. Sul telefono premete **Apri la fotocamera** e inquadrate qualcosa.

**Funziona se** sul telefono compaiono il nome del PC, la scritta **MATLAB sta analizzando** e "Vedo N oggetti" con i riquadri sugli oggetti. Per fermare chiudete la figura "Prova MATLAB": il telefono resta collegato. Un PC accetta un solo telefono alla volta.

In basso sul telefono c'è il selettore **Video | Foto | Dati**. In **Video** le immagini partono di continuo, fino a 15 al secondo, e il pulsante rosso mette in pausa. In **Foto** il pulsante bianco scatta una foto: resta ferma sullo schermo con i riquadri finché non premete la freccia. In **Dati** il pulsante blu scatta una foto e `ACQUISISCI_DATI` la salva nel PC, senza analizzarla: serve a raccogliere le foto per insegnare oggetti nuovi. In alto il telefono mostra cosa sta cercando MATLAB, per esempio "oggetti · bottle, cup · max 5".

## Il componente Telefono

Collega il telefono al PC. Lo usate con quattro comandi:

| Comando | Cosa fa |
| --- | --- |
| `tel = Telefono();` | Avvia il collegamento e mostra la finestra con il QR code |
| `[img, info] = tel.snapshot("Nuovo", true);` | Restituisce l'ultima foto (RGB `uint8`); con `"Nuovo", true` aspetta una foto mai letta. `info` ha `numero`, `nuovo`, `fps`, `collegato`, `modo` (`"video"`, `"foto"` o `"dati"`) |
| `tel.inviaRisultato(r);` | Mostra il risultato `r` sullo schermo del telefono |
| `tel.chiudi();` | Chiude il collegamento (`tel.mostra()` riapre la finestra del QR) |

Il risultato `r` è una struct con questi campi, tutti facoltativi:

| Campo | Esempio | Sul telefono |
| --- | --- | --- |
| `titolo` | `"Vedo 2 mele"` | La scritta grande |
| `colore` | `"verde"`, `"giallo"`, `"rosso"`, `"grigio"`, `"blu"` o `"#RRGGBB"` | Il colore del riquadro |
| `dettaglio` | `"Rischio basso"` | La riga sotto il titolo |
| `voci` | `struct('nome', {"2 mele","1 pera"}, 'ok', {[],[]})` | Le etichette; con `ok` vero o falso compaiono ✓ o ✗ |
| `box` | `struct('x',0.4,'y',0.1,'w',0.2,'h',0.15,'etichetta',"mela 82%",'colore',"giallo")` | I riquadri sull'immagine |

Le coordinate dei `box` sono **frazioni della foto**, tra 0 e 1.

## Il componente Riconoscitore

Trova gli oggetti in una foto con una rete **YOLOE** (Ultralytics) che gira dentro MATLAB. Ogni modello conosce un elenco di etichette: **voi scegliete il modello** e, se volete, **solo alcune delle sue etichette**.

| Comando | Cosa fa |
| --- | --- |
| `r = Riconoscitore("oggetti");` | 80 oggetti comuni: persone, bottiglie, tazze, telefoni, sedie, … |
| `r = Riconoscitore("frutta");` | Un altro modello della cartella `modelli` |
| `r = Riconoscitore("frutta", Etichette=["apple","pear"]);` | Solo alcune etichette del modello |
| `Riconoscitore.modelli()` | Elenca i modelli e le loro etichette |
| `r.Soglia = 0.3;` | Scarta gli oggetti con punteggio sotto 0,3 |
| `r.MaxOggetti = 5;` | Tiene al massimo i 5 oggetti più sicuri |
| `ogg = r.rileva(img);` | Gli oggetti trovati nella foto |
| `r.trova("bottle")` | Cerca tra le etichette del modello |
| `r.mostra(img, ogg)` | Disegna la foto con i riquadri |
| `ris = r.perTelefono(ogg, img);` | Prepara un risultato standard ("Vedo 3 oggetti") per `tel.inviaRisultato` |

`ogg` è una tabella con una riga per oggetto: `ogg.Etichetta` (il nome), `ogg.Punteggio` (da 0 a 1), `ogg.Box` (`[x y larghezza altezza]` in pixel) e `ogg.Classe` (il numero dell'etichetta).

**I modelli.** Nel kit ci sono `oggetti` (80 oggetti comuni), `frutta` (apple, pear, orange, banana, lemon) e `bottiglie` (coca-cola bottle, water bottle, aluminum can, glass). Ogni modello è una cartella dentro `modelli` con un file `classi.mat`. Per riconoscere altro create un modello vostro, come spiegato qui sotto.

## Insegnare oggetti nuovi

Per ogni classe il modello salva un'**impronta**: 512 numeri che descrivono l'oggetto. La rete calcola gli stessi 512 numeri per ogni zona della foto e li confronta con le impronte: dove sono simili, c'è l'oggetto. Un'impronta si ottiene in due modi, e nello stesso modello potete usarli entrambi:

- **da un nome in inglese**, per gli oggetti che la rete conosce già (`hard hat`, `safety glasses`, `work gloves`…);
- **da alcune foto con i riquadri**, per gli oggetti che la rete non conosce o che riconosce male (una mascherina FFP2, il gilet di un'azienda…). Si calcola l'impronta di ogni riquadro e si fa la media. La rete non viene addestrata di nuovo: ci vogliono pochi secondi.

**1. Classi da nomi.** Cercate le parole che la rete conosce, poi create il modello:

```matlab
cerca_parole("glass")       % safety glasses, eyeglasses, wine glass, ...
insegna("dpi", Testo=["hard hat", "safety glasses", "work gloves"])
r = Riconoscitore("dpi");
```

**2. Classi da foto scattate da voi.**

1. Aprite **`ACQUISISCI_DATI.m`** e premete Run. Sul telefono scegliete **Dati** e scattate: ogni foto finisce in `il_mio_progetto/dati/images`.
2. Aprite **`ETICHETTA_FOTO.m`** e premete Run. Aggiungete la classe (per esempio `ffp2 mask`), premete **+ Disegna riquadro** (o il tasto R) e trascinate un rettangolo attorno all'oggetto. Con le frecce passate alla foto successiva. Tutto si salva da solo.
3. Premete **Insegna al modello…**: scrivete il nome del modello e, se volete, altre classi da nomi (`hard hat, work gloves`).

**Quante foto?** Nelle prove con giubbotti e scarpe da lavoro, 1 foto dava risultati scarsi, **5 foto per oggetto** già buoni, 20 non miglioravano di più. Cambiate angolazione, distanza, luce e sfondo tra una foto e l'altra, e disegnate il riquadro stretto attorno all'oggetto.

**3. Classi da un dataset scaricato.** Va bene qualsiasi dataset in formato **YOLO** (per esempio da Roboflow Universe o Ultralytics): una cartella con `data.yaml` (o `classes.txt`), `images/` e `labels/`. Non serve etichettarlo:

```matlab
insegna("dpi", Testo=["hard hat"], Dati="percorso/del/dataset/train", Classi=["Vest", "mask"], MaxFoto=30)
```

`Classi` sceglie quali classi del dataset usare; `MaxFoto` quante foto al massimo prendere per ogni classe (scelte lungo tutto il dataset). Anche `il_mio_progetto/dati`, la cartella di `ACQUISISCI_DATI` ed `ETICHETTA_FOTO`, è in formato YOLO: si può passare a `insegna` con `Dati="il_mio_progetto/dati"`, e si possono aggiungere foto quando si vuole.

Il modello finisce in `modelli/<nome>` (un file `classi.mat` di pochi kB) e si usa come gli altri: `Riconoscitore("<nome>")`, oppure il campo Modello del blocco Riconoscitore in Simulink. Se create di nuovo un modello con lo stesso nome, quello vecchio viene sostituito.

## I blocchi Simulink

La libreria `blocchi_telefono.slx` contiene tre blocchi: apritela e trascinate i blocchi nel vostro modello. Facendo doppio clic su un blocco si aprono le sue impostazioni. Per vederli già collegati aprite **`PROVA_SIMULINK.slx`**.

| Blocco | Ingressi | Uscite | Impostazioni |
| --- | --- | --- | --- |
| **Fotocamera telefono** | – | `Immagine` (altezza × larghezza × 3), `Nuova`, `Collegato` | Dimensioni dell'immagine (640 × 480), ogni quanto leggere una foto (0,1 s = 10 al secondo), avvio automatico |
| **Riconoscitore** | `Immagine` | `Oggetti` (una riga per oggetto: x, y, larghezza, altezza, punteggio, classe), `Numero` | **Modello** e **cosa riconoscere** (anche dall'elenco), soglia, numero massimo di oggetti |
| **Schermo telefono** | `Oggetti`, `Livello` | – | I messaggi per ogni livello, per esempio `Tutto ok\|Attenzione\|Pericolo`, e i loro colori |

Lo Schermo disegna sempre i riquadri degli oggetti. Con `Livello` = 0 mostra solo cosa vede; con 1, 2, 3... il titolo diventa il messaggio corrispondente, nel suo colore.

**Un solo clic per partire.** Basta aprire il modello, anche con doppio clic sul file: compaiono subito la finestra del QR code e il server. Appena il telefono comincia a inviare le foto, la simulazione parte da sola, senza premere Run. Se la fermate con Stop, riparte quando il telefono si scollega e si ricollega, oppure con Run. Per spegnere l'avvio automatico togliete la spunta nel blocco Fotocamera telefono.

**Scegliere cosa riconoscere.** Doppio clic sul Riconoscitore e poi il pulsante **Scegli modello e oggetti dall'elenco…**: si apre una finestra con il menu dei modelli e l'elenco delle cose che il modello sa riconoscere, con le caselle da spuntare e una ricerca. Nessuna spunta vuol dire tutto. Modello e oggetti si possono cambiare anche mentre la simulazione gira; il numero massimo di oggetti solo a simulazione ferma.

**Il vostro primo modello (5 minuti):**

1. Eseguite `INIZIA_QUI.m`, che aggiunge il kit ai percorsi di MATLAB. Poi create un nuovo modello Simulink vuoto e salvatelo in `il_mio_progetto`.
2. Aprite `blocchi_telefono.slx` e trascinate i tre blocchi nel modello.
3. Collegate `Immagine` → Riconoscitore e `Oggetti` → Schermo.
4. Aggiungete un blocco **Constant** con valore 0 e collegatelo a `Livello`.
5. In **Stop time** scrivete `inf` e salvate. Da questo momento basta aprire il modello: compare il QR code e, appena il telefono invia le foto, la simulazione parte da sola.
6. Doppio clic sul Riconoscitore, poi **Scegli modello e oggetti dall'elenco…**: scegliete il modello (per esempio `frutta`), spuntate per esempio apple e banana e premete OK.

Al posto della Constant mettete la vostra logica: contare gli oggetti, confrontarli con una soglia, calcolare un livello di rischio.

## Il vostro progetto

**Fase 1 – Riconoscere oggetti (adesso).** Scegliete voi cosa riconoscere: frutta, bottiglie, oggetti della scrivania. Il telefono deve mostrare cosa vede, con i riquadri e un elenco. Fatelo prima in MATLAB partendo da `PROVA_MATLAB.m`, poi in Simulink partendo da `PROVA_SIMULINK.slx`. Salvate le vostre copie in `il_mio_progetto`.

- [ ] Il telefono mostra gli oggetti che avete scelto
- [ ] Avete misurato quante volte li riconosce correttamente, con almeno 20 foto
- [ ] In Simulink: Fotocamera → Riconoscitore → la vostra logica → Schermo

**Fasi successive (prossime lezioni).** Aggiungerete una valutazione del rischio. Poi insegnerete alla rete a riconoscere i DPI (casco, giubbotto, guanti, occhiali, mascherine…), con almeno 4 classi tra nomi e foto, e modificherete lo schema Simulink di conseguenza. Il nuovo modello si usa come qualsiasi altro della cartella `modelli`.

## Problemi frequenti

| Problema | Soluzione |
| --- | --- |
| Il telefono non apre la pagina | Telefono e PC devono essere sulla stessa rete. Le reti dell'università spesso isolano i dispositivi: attivate l'**hotspot del telefono**, collegate il PC all'hotspot e premete **Aggiorna rete** nella finestra del QR |
| Il telefono dice "PC già occupato" | Un altro telefono è collegato al vostro PC: nella finestra del QR premete **Nuovo codice** |
| Il telefono non accetta il certificato | Nella finestra del QR premete **Link solo foto**: funziona senza certificato, con foto singole |
| Il telefono dice "MATLAB non sta leggendo" | Il collegamento c'è, ma non gira nessun programma: eseguite il vostro script o aprite/avviate il modello Simulink |
| Ho chiuso la finestra del QR | Il collegamento resta attivo: `tel.mostra()` la riapre |
| Un oggetto non viene mai trovato | Abbassate la soglia, oppure controllate con `r.trova("...")` che l'etichetta sia nel modello |
| "Il modello non conosce: …" | Scegliete tra le etichette elencate nel messaggio, oppure create un modello vostro con `insegna` |
| "… non è nel vocabolario" | Provate un sinonimo con `cerca_parole`, oppure insegnate l'oggetto con le foto |
| Il telefono in modalità Dati dice "MATLAB non risponde" | Avviate `ACQUISISCI_DATI.m` |
| Un oggetto insegnato con le foto si confonde con altri | Aggiungete foto più varie (5–20), alzate la soglia, disegnate riquadri stretti |
| "Java non trovato" oppure "no runtime environment for Java" | Vedete la riga "Java non trovato" del Passo 0: MATLAB Support for OpenJDK (R2026a e successivi) oppure Amazon Corretto 11 (R2025b e precedenti) |
| "Serve Deep Learning Toolbox" | **Home → Add-Ons → Get Add-Ons**, cercate Deep Learning Toolbox e installatelo, poi rieseguite `INIZIA_QUI` |
