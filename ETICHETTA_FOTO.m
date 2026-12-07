%% ETICHETTA_FOTO  Disegnate i riquadri sulle foto e insegnate gli oggetti nuovi al modello.
% Si apre una finestra con le foto di il_mio_progetto/dati:
%   - a destra aggiungete le classi (es. "ffp2 mask") e scegliete quella attiva;
%   - "+ Disegna riquadro" (o tasto R): trascinate un rettangolo attorno all'oggetto;
%   - frecce sinistra/destra per cambiare foto. Tutto si salva da solo.
%   - "Insegna al modello...": crea il modello con le vostre classi (+ eventuali
%     classi da nomi, es. hard hat) da usare con Riconoscitore o in Simulink.
%
% Avete un dataset scaricato (formato YOLO: images/, labels/, data.yaml)?
% Non serve etichettarlo: usatelo direttamente con
%     insegna("mio_modello", Dati="percorso/del/dataset", Classi=["vest"])

radice = fileparts(mfilename('fullpath'));
if ~isfile(fullfile(radice, 'INIZIA_QUI.m')), radice = fileparts(radice); end
addpath(genpath(radice));
etichettatore(fullfile(radice, 'il_mio_progetto', 'dati'));
