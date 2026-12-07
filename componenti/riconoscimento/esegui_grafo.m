function varargout = esegui_grafo(g, varargin)
%ESEGUI_GRAFO  Esegue una rete salvata come grafo.mat (pesi e operazioni come semplici numeri).
%   Serve ai PC con un MATLAB piu' vecchio di quello che ha preparato i modelli:
%   grafo.mat si apre con qualsiasi versione e qui si usano solo funzioni presenti
%   da tempo (dlconv, maxpool, pagemtimes). Non serve modificarla.
%
%   g : contenuto di grafo.mat (struct)
%   varargin : ingressi in ordine ONNX invertito (es. immagine [larghezza x altezza x 3] single 0..1)
%   varargout: uscite della rete, nello stesso ordine del file ONNX

V = g.valori;
if isfield(g, 'idIngressi'), idIn = g.idIngressi; else, idIn = g.idIngresso; end
if isfield(g, 'idUscite'), idOut = g.idUscite; else, idOut = g.idUscita; end
for j = 1:numel(varargin), V{idIn(j)} = varargin{j}; end
for k = 1:numel(g.operazioni)
    i = g.ingressi{k};
    u = g.uscite{k};
    a = g.attributi{k};
    x = V{i(1)};
    switch g.operazioni{k}
        case 'Conv'
            y = dlconv(dlarray(x, 'SSCB'), a.W, 0, 'Stride', a.passo(:).', 'Padding', a.bordo, ...
                'DilationFactor', a.dilata(:).');
            y = extractdata(y) + reshape(a.b, 1, 1, []);
        case 'Sigmoid'
            y = 1 ./ (1 + exp(-x));
        case 'Mul'
            y = x .* V{i(2)};
        case 'Add'
            y = x + V{i(2)};
        case 'Sub'
            y = x - V{i(2)};
        case 'Div'
            y = x ./ V{i(2)};
        case 'Concat'
            y = cat(a.dim, V{i});
        case 'Split'
            fine = cumsum(a.parti(:).');
            inizio = [1, fine(1:end - 1) + 1];
            for j = 1:numel(u)
                idx = repmat({':'}, 1, max(ndims(x), a.dim));
                idx{a.dim} = inizio(j):fine(j);
                V{u(j)} = x(idx{:});
            end
            continue
        case 'MaxPool'
            y = extractdata(maxpool(dlarray(x, 'SSCB'), a.finestra(:).', 'Stride', a.passo(:).', 'Padding', a.bordo));
        case 'Resize'
            s = num2cell(a.scala(:).');
            y = repelem(x, s{:});
        case 'Reshape'
            y = reshape(x, a.forma(:).');
        case 'Transpose'
            y = permute(x, a.ordine(:).');
        case 'MatMul'
            y = pagemtimes(V{i(2)}, x);
        case 'Softmax'
            e = exp(x - max(x, [], a.dim));
            y = e ./ sum(e, a.dim);
        case 'Slice'
            idx = repmat({':'}, 1, max(ndims(x), max(a.tagli(:, 1))));
            for t = 1:size(a.tagli, 1)
                idx{a.tagli(t, 1)} = a.tagli(t, 2):a.tagli(t, 3):a.tagli(t, 4);
            end
            y = x(idx{:});
        otherwise
            error('esegui_grafo:operazione', 'Operazione non supportata: %s', g.operazioni{k});
    end
    V{u(1)} = y;
end
varargout = V(idOut(1:max(nargout, 1)));
end
