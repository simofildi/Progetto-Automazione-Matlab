function ds = leggi_dataset(cartella)
%LEGGI_DATASET  Legge una cartella di foto etichettate nel formato YOLO. Non serve modificarla.
%   ds = leggi_dataset("il_mio_progetto/dati")
%   Va bene sia la cartella creata con ACQUISISCI_DATI / ETICHETTA_FOTO, sia un dataset
%   scaricato (per esempio da Roboflow o Ultralytics, formato "YOLO"):
%       classes.txt  oppure  data.yaml      i nomi delle classi
%       .../images/foto.jpg                 le foto (anche in sottocartelle train, val...)
%       .../labels/foto.txt                 una riga per riquadro: classe cx cy w h (da 0 a 1)
%
%   ds.nomi       nomi delle classi (string)
%   ds.immagini   percorsi delle foto che hanno un file di etichette
%   ds.riquadri   per ogni foto, matrice N x 5: [classe(0,1,...) cx cy w h]

cartella = char(cartella);
radiceKit = fileparts(fileparts(fileparts(mfilename('fullpath'))));
if ~isfolder(cartella) && isfolder(fullfile(radiceKit, cartella))
    cartella = fullfile(radiceKit, cartella);          % es. "il_mio_progetto/dati" da qualsiasi cartella
end
if ~isfolder(cartella)
    error('leggi_dataset:cartella', 'Cartella non trovata: %s', cartella);
end
ds.nomi = leggiNomi(cartella);

foto = [dir(fullfile(cartella, '**', '*.jpg')); dir(fullfile(cartella, '**', '*.jpeg')); ...
        dir(fullfile(cartella, '**', '*.png')); dir(fullfile(cartella, '**', '*.JPG'))];
[~, u] = unique(lower(fullfile({foto.folder}, {foto.name})));    % su Mac e Windows .jpg e .JPG coincidono
foto = foto(sort(u));
ds.immagini = strings(0, 1);
ds.riquadri = {};
for k = 1:numel(foto)
    f = fullfile(foto(k).folder, foto(k).name);
    [cart, nome] = fileparts(f);
    sep = filesep;
    i = strfind([cart sep], [sep 'images' sep]);
    if isempty(i), continue; end
    i = i(end);
    cartLbl = [cart(1:i) 'labels' cart(i + 7:end)];
    lbl = fullfile(cartLbl, [nome '.txt']);
    if ~isfile(lbl), continue; end                      % foto non ancora etichettata
    ds.immagini(end + 1, 1) = string(f);
    ds.riquadri{end + 1, 1} = leggiEtichette(lbl);
end
end

% -------------------------------------------------------------------------
function nomi = leggiNomi(cartella)
% classes.txt o data.yaml nella cartella o, se si e' indicata per esempio "train", piu' in alto
c = cartella;
for livello = 1:3
    if isfile(fullfile(c, 'classes.txt')) || ~isempty([dir(fullfile(c, '*.yaml')); dir(fullfile(c, '*.yml'))])
        cartella = c;
        break
    end
    c = fileparts(c);
end
f = fullfile(cartella, 'classes.txt');
if isfile(f)
    nomi = strip(splitlines(string(fileread(f))));
    nomi = nomi(nomi ~= "");
    return
end
y = [dir(fullfile(cartella, '*.yaml')); dir(fullfile(cartella, '*.yml'))];
if isempty(y)
    error('leggi_dataset:nomi', 'Nella cartella manca classes.txt (o data.yaml) con i nomi delle classi.');
end
testo = splitlines(string(fileread(fullfile(y(1).folder, y(1).name))));
nomi = strings(0, 1);
for k = 1:numel(testo)
    r = testo(k);
    if startsWith(strtrim(r), "names:")
        dopo = strtrim(extractAfter(r, "names:"));
        if startsWith(dopo, "[")                         % names: ['a', 'b']
            dopo = erase(dopo, ["[", "]", "'", '"']);
            nomi = strtrim(split(dopo, ","));
            nomi = nomi(nomi ~= "");
            return
        end
        for j = k + 1:numel(testo)                       % names:\n  0: a\n  1: b   oppure  - a
            t = strtrim(testo(j));
            if t == "" || ~(startsWith(testo(j), " ") || startsWith(t, "-")), break; end
            t = regexprep(t, '^(-|\d+\s*:)\s*', '');
            nomi(end + 1, 1) = strtrim(erase(t, ["'", '"'])); %#ok<AGROW>
        end
        return
    end
end
error('leggi_dataset:nomi', 'Non trovo "names:" in %s', y(1).name);
end

function R = leggiEtichette(f)
R = zeros(0, 5);
righe = splitlines(string(fileread(f)));
for k = 1:numel(righe)
    v = str2double(split(strtrim(righe(k))));
    v = v(~isnan(v));
    if numel(v) == 5
        R(end + 1, :) = v(:).'; %#ok<AGROW>
    elseif numel(v) >= 7 && mod(numel(v) - 1, 2) == 0   % poligono: classe x1 y1 x2 y2 ...
        x = v(2:2:end); y = v(3:2:end);
        R(end + 1, :) = [v(1), (min(x) + max(x)) / 2, (min(y) + max(y)) / 2, max(x) - min(x), max(y) - min(y)]; %#ok<AGROW>
    end
end
end
