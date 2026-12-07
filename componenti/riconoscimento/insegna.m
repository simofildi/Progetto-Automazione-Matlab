function cartella = insegna(nome, opz)
%INSEGNA  Crea un modello nuovo per il Riconoscitore, con classi da nomi e/o da foto.
%
%   Da nomi (in inglese, parole del vocabolario: cerca_parole("glass")):
%       insegna("dpi_gruppo1", Testo=["hard hat", "work gloves", "safety glasses"])
%
%   Da foto con i riquadri (le vostre, o un dataset scaricato in formato YOLO):
%       insegna("dpi_gruppo1", Dati="il_mio_progetto/dati")
%
%   Insieme (per esempio 3 classi da nomi + 1 insegnata con le foto):
%       insegna("dpi_gruppo1", Testo=["hard hat", "work gloves", "safety glasses"], ...
%                              Dati="il_mio_progetto/dati")
%
%   Opzioni:
%       Classi=["ffp2 mask"]   dal dataset usa solo queste classi
%       MaxFoto=30             per ogni classe usa al massimo tante foto (di piu' = piu' lento)
%
%   Il modello finisce in modelli/<nome>: usatelo con Riconoscitore("<nome>")
%   o nel campo "Modello" del blocco Simulink Riconoscitore.
%   Con le foto non si "addestra" la rete: per ogni classe si calcola un'impronta
%   (la media delle impronte di ogni foto). Servono almeno 3-5 foto per classe,
%   con angolazioni, distanze e sfondi diversi.

arguments
    nome (1,1) string
    opz.Testo string = strings(0, 1)
    opz.Dati (1,1) string = ""
    opz.Classi string = strings(0, 1)
    opz.MaxFoto (1,1) double {mustBePositive} = 30
end

nome = string(matlab.lang.makeValidName(nome));
nomi = strings(0, 1);
E = zeros(0, 512, 'single');
origine = strings(0, 1);

% ---- classi da nomi
testo = strtrim(split(strjoin(opz.Testo, ","), ","));
testo = testo(testo ~= "");
if ~isempty(testo)
    [parole, V] = yoloe_aperta("vocabolario");
    for t = testo.'
        k = find(strcmpi(parole, t), 1);
        if isempty(k)
            simili = parole(contains(parole, t, 'IgnoreCase', true) | ...
                contains(parole, split(t)', 'IgnoreCase', true));
            error('insegna:parola', ['"%s" non e'' nel vocabolario.\nParole simili: %s\n' ...
                'Oppure insegnatela con le foto (Dati=...).'], t, strjoin(simili(1:min(end, 15)), ', '));
        end
        nomi(end + 1, 1) = t; %#ok<AGROW>
        E(end + 1, :) = V(k, :); %#ok<AGROW>
        origine(end + 1, 1) = "testo"; %#ok<AGROW>
    end
end

% ---- classi da foto
if opz.Dati ~= ""
    ds = leggi_dataset(opz.Dati);
    if isempty(ds.immagini)
        error('insegna:foto', ['In "%s" non ci sono foto etichettate.\n' ...
            'Disegnate i riquadri con ETICHETTA_FOTO.'], opz.Dati);
    end
    usa = 1:numel(ds.nomi);
    if ~isempty(opz.Classi)
        usa = find(ismember(lower(ds.nomi), lower(opz.Classi)));
        manca = opz.Classi(~ismember(lower(opz.Classi), lower(ds.nomi)));
        if ~isempty(manca)
            error('insegna:classe', 'Nel dataset non c''e'' la classe "%s". Classi del dataset: %s', ...
                manca(1), strjoin(ds.nomi, ', '));
        end
    end
    for c = usa(:).'
        nc = ds.nomi(c);
        if any(strcmpi(nomi, nc))
            error('insegna:doppia', 'La classe "%s" e'' sia nei nomi (Testo) sia nelle foto: lasciatela in uno solo.', nc);
        end
        conClasse = find(cellfun(@(b) any(b(:, 1) == c - 1), ds.riquadri));
        if isempty(conClasse)
            warning('insegna:vuota', 'Nessuna foto con la classe "%s": la salto.', nc);
            continue
        end
        if numel(conClasse) > opz.MaxFoto                    % foto distribuite su tutto il dataset
            conClasse = conClasse(round(linspace(1, numel(conClasse), opz.MaxFoto)));
        end
        fprintf('[insegna] "%s": %d foto ', nc, numel(conClasse));
        somma = zeros(1, 512); n = 0;
        for i = conClasse(:).'
            img = imread(ds.immagini(i));
            b = ds.riquadri{i};
            b = b(b(:, 1) == c - 1, 2:5);
            M = maschera(img, b);
            if ~any(M(:)), continue; end
            [tela] = letterbox640(img);
            somma = somma + yoloe_aperta("impronta", tela, M);
            n = n + 1;
            fprintf('.');
        end
        fprintf('\n');
        if n == 0, continue; end
        nomi(end + 1, 1) = nc; %#ok<AGROW>
        E(end + 1, :) = single(somma / norm(somma)); %#ok<AGROW>
        origine(end + 1, 1) = "foto (" + n + ")"; %#ok<AGROW>
    end
end

if isempty(nomi)
    error('insegna:vuoto', 'Nessuna classe: indicate Testo=[...] e/o Dati="cartella con le foto".');
end

cartella = fullfile(Riconoscitore.cartellaDeiModelli(), nome);
if ~isfolder(cartella), mkdir(cartella); end
impronte = E; %#ok<NASGU>
save(fullfile(cartella, 'classi.mat'), 'nomi', 'impronte', 'origine');
Riconoscitore.svuotaMemoria();

fprintf('\nModello "%s" creato (%d classi):\n', nome, numel(nomi));
for k = 1:numel(nomi)
    fprintf('   %-24s %s\n', nomi(k), origine(k));
end
fprintf('Usatelo con  r = Riconoscitore("%s");  oppure nel blocco Riconoscitore, campo Modello.\n\n', nome);
end

% -------------------------------------------------------------------------
function M = maschera(img, b)
% Riquadri (cx cy w h in 0..1 dell'immagine) -> maschera 80x80 sulla tela 640 (come Ultralytics).
[h, w, ~] = size(img);
[~, scala, dx, dy] = letterbox640(img);
r = (0:79)';                                                % righe (y)
c = 0:79;                                                   % colonne (x)
M = false(80, 80);
for k = 1:size(b, 1)
    x1 = ((b(k, 1) - b(k, 3) / 2) * w * scala + dx) / 8;
    x2 = ((b(k, 1) + b(k, 3) / 2) * w * scala + dx) / 8;
    y1 = ((b(k, 2) - b(k, 4) / 2) * h * scala + dy) / 8;
    y2 = ((b(k, 2) + b(k, 4) / 2) * h * scala + dy) / 8;
    M = M | ((r >= y1) & (r < y2) & (c >= x1) & (c < x2));
end
end
