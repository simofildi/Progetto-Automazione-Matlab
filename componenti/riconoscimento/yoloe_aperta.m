function varargout = yoloe_aperta(azione, varargin)
%YOLOE_APERTA  La rete YOLOE "aperta" del kit. Non serve modificarla.
%   Le classi di un modello sono "impronte" (vettori di 512 numeri): da un nome
%   (vocabolario) o da foto con i riquadri (impronta visiva). La rete calcola per
%   ogni zona dell'immagine 512 "caratteristiche"; il punteggio di una classe e'
%   sigmoid(impronta * caratteristiche + bias).
%
%   [riquadri, car] = yoloe_aperta("rileva", tela)   tela 640x640x3 uint8 (letterbox640)
%       riquadri [4 x 8400]: cx cy w h in pixel della tela;  car [512 x 8400]
%   b = yoloe_aperta("bias")                         [1 x 8400]
%   v = yoloe_aperta("impronta", tela, maschera)     maschera 80x80 logical (riquadri / 8)
%       v [1 x 512], lunghezza 1
%   [parole, E] = yoloe_aperta("vocabolario")        parole note e loro impronte [N x 512]
%   yoloe_aperta("svuota")                           dimentica le reti caricate

switch string(azione)
    case "rileva"
        net = carica("aperta");
        X = single(varargin{1}) / 255;
        if isstruct(net)                                        % grafo (Mac Intel)
            [r, c] = esegui_grafo(net, permute(X, [2 1 3]));
            r = r.'; c = c.';
        else
            [r, c] = predict(net, dlarray(X, 'SSCB'));
            r = reshape(extractdata(r), 4, []);
            c = reshape(extractdata(c), 512, []);
        end
        varargout = {double(r), c};
    case "impronta"
        net = carica("impronta");
        X = single(varargin{1}) / 255;
        M = single(varargin{2});
        if isstruct(net)
            v = esegui_grafo(net, permute(X, [2 1 3]), M.');
        else
            v = extractdata(predict(net, dlarray(X, 'SSCB'), dlarray(M, 'SSCB')));
        end
        v = double(v(:)).';
        varargout = {v / norm(v)};
    case "bias"
        varargout = {carica("bias")};
    case "vocabolario"
        v = carica("vocabolario");
        varargout = {v.parole, v.impronte};
    case "svuota"
        memoria(true);
    otherwise
        error('yoloe_aperta:azione', 'Azione sconosciuta: %s', azione);
end
end

% -------------------------------------------------------------------------
function x = carica(nome)
nome = char(nome);
m = memoria();
if isKey(m, nome), x = m(nome); return; end
c = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'yoloe');
switch nome
    case "bias"
        s = load(fullfile(c, 'bias.mat')); x = double(s.bias(:)).';
    case "vocabolario"
        s = load(fullfile(c, 'vocabolario.mat'));
        x.parole = strtrim(string(s.parole(:)));
        x.impronte = single(s.impronte);
    otherwise                                                   % "aperta" o "impronta"
        if usaGrafo()
            x = load(fullfile(c, "grafo_" + nome + ".mat"));
        else
            v = "R2026b";
            fv = fullfile(c, 'versione_matlab.txt');
            if isfile(fv), v = strtrim(string(fileread(fv))); end
            if isMATLABReleaseOlderThan(v)
                error('yoloe_aperta:versione', ['La rete del kit e'' stata preparata con MATLAB %s e il vostro ' ...
                    'e'' R%s. Aggiornate MATLAB a %s (o piu'' recente) e riprovate.'], v, version('-release'), v);
            end
            addpath(fullfile(c, "rete_" + nome));               % livelli generati da MATLAB
            s = load(fullfile(c, "rete_" + nome, 'rete.mat'), 'net');
            x = s.net;
        end
end
m(char(nome)) = x; %#ok<NASGU> (handle)
end

function si = usaGrafo()
% Mac con processore Intel (MATLAB fermo a R2025b): rete salvata come semplici numeri.
si = (ismac && strcmp(computer('arch'), 'maci64')) || getenv('KIT_TELEFONO_USA_ONNX') == "grafo";
end

function m = memoria(svuota)
persistent mappa
if isempty(mappa) || (nargin && svuota)
    mappa = containers.Map('KeyType', 'char', 'ValueType', 'any');
end
m = mappa;
end
