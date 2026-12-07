function etichettatore(cartella)
%ETICHETTATORE  Finestra per disegnare i riquadri sulle foto e scegliere la classe.
%   Si apre con ETICHETTA_FOTO. Non serve modificarla.
%   La cartella ha il formato YOLO: images/ (le foto), labels/ (i riquadri), classes.txt (le classi).

if nargin < 1 || strlength(string(cartella)) == 0
    radice = fileparts(fileparts(fileparts(mfilename('fullpath'))));
    cartella = fullfile(radice, 'il_mio_progetto', 'dati');
end
cartella = char(cartella);
cImg = fullfile(cartella, 'images');
cLbl = fullfile(cartella, 'labels');
fClassi = fullfile(cartella, 'classes.txt');
if ~isfolder(cImg), mkdir(cImg); end
if ~isfolder(cLbl), mkdir(cLbl); end

S.classi = leggiClassi();
S.foto = elencoFoto();
S.k = min(1, numel(S.foto));
S.roi = images.roi.Rectangle.empty;
S.img = [];
S.muto = false;                     % true mentre si cambia foto: non salvare
colori = lines(12);

f = uifigure('Name', 'Etichetta le foto - ' + string(cartella), 'Position', [60 60 1200 740]);
g = uigridlayout(f, [2 3], 'ColumnWidth', {230, '1x', 270}, 'RowHeight', {'1x', 44}, 'Padding', 10);

lista = uilistbox(g, 'ValueChangedFcn', @(~, e) vaiA(e.Value));
lista.Layout.Row = 1; lista.Layout.Column = 1;

ax = uiaxes(g);
ax.Layout.Row = 1; ax.Layout.Column = 2;
axis(ax, 'off'); disableDefaultInteractivity(ax); ax.Toolbar.Visible = 'off';

p = uigridlayout(g, [13 1], 'RowHeight', {20, 30, 14, 20, 30, 30, 14, 20, '1x', 40, 32, 14, 52}, 'Padding', 0);
p.Layout.Row = 1; p.Layout.Column = 3;
uilabel(p, 'Text', 'Classe dei nuovi riquadri', 'FontWeight', 'bold');
dd = uidropdown(p, 'Items', {''});
uilabel(p, 'Text', '');
uilabel(p, 'Text', 'Nuova classe (es. ffp2 mask)', 'FontWeight', 'bold');
nuova = uieditfield(p, 'Placeholder', 'nome della classe');
uibutton(p, 'Text', 'Aggiungi classe', 'ButtonPushedFcn', @(~, ~) aggiungiClasse());
uilabel(p, 'Text', '');
uilabel(p, 'Text', 'Riquadri in questa foto', 'FontWeight', 'bold');
elencoBox = uilistbox(p, 'Items', {}, 'ValueChangedFcn', @(~, ~) evidenzia());
uibutton(p, 'Text', '+ Disegna riquadro  (tasto R)', 'FontWeight', 'bold', 'FontSize', 14, ...
    'BackgroundColor', [0.20 0.78 0.35], 'FontColor', [1 1 1], 'ButtonPushedFcn', @(~, ~) disegna());
uibutton(p, 'Text', 'Elimina riquadro selezionato', 'ButtonPushedFcn', @(~, ~) eliminaBox());
uilabel(p, 'Text', '');
uibutton(p, 'Text', 'Insegna al modello...', 'FontWeight', 'bold', 'FontSize', 15, ...
    'BackgroundColor', [0 0.48 1], 'FontColor', [1 1 1], 'ButtonPushedFcn', @(~, ~) insegnaModello());

nav = uigridlayout(g, [1 5], 'ColumnWidth', {130, 130, '1x', 150, 130}, 'Padding', 0);
nav.Layout.Row = 2; nav.Layout.Column = [1 3];
uibutton(nav, 'Text', '< Precedente', 'ButtonPushedFcn', @(~, ~) vaiA(S.k - 1));
uibutton(nav, 'Text', 'Successiva >', 'ButtonPushedFcn', @(~, ~) vaiA(S.k + 1));
info = uilabel(nav, 'Text', '', 'HorizontalAlignment', 'center');
uibutton(nav, 'Text', 'Aggiorna elenco foto', 'ButtonPushedFcn', @(~, ~) aggiornaFoto());
uibutton(nav, 'Text', 'Elimina foto', 'ButtonPushedFcn', @(~, ~) eliminaFoto());

f.KeyPressFcn = @tasto;
aggiornaClassi();
aggiornaLista();
mostra();

% =====================================================================
    function c = leggiClassi()
        c = strings(0, 1);
        if isfile(fClassi)
            c = strip(splitlines(string(fileread(fClassi))));
            c = c(c ~= "");
        end
    end

    function e = elencoFoto()
        d = [dir(fullfile(cImg, '*.jpg')); dir(fullfile(cImg, '*.jpeg')); dir(fullfile(cImg, '*.png'))];
        [~, u] = unique(lower({d.name}));
        e = string({d(u).name})';
    end

    function aggiornaClassi()
        if isempty(S.classi)
            dd.Items = {'(aggiungete una classe)'};
        else
            v = dd.Value;
            dd.Items = cellstr(S.classi);
            if any(strcmp(S.classi, v)), dd.Value = v; end
        end
    end

    function aggiornaLista()
        voci = strings(numel(S.foto), 1);
        for i = 1:numel(S.foto)
            n = numel(leggiBox(S.foto(i)));
            if n > 0
                voci(i) = sprintf('[%d]  %s', n / 5, S.foto(i));
            else
                voci(i) = S.foto(i);
            end
        end
        lista.Items = cellstr(voci);
        lista.ItemsData = 1:numel(S.foto);
        if S.k >= 1, lista.Value = S.k; end
    end

    function b = leggiBox(nomeFoto)
        b = zeros(0, 5);
        [~, n] = fileparts(nomeFoto);
        fl = fullfile(cLbl, n + ".txt");
        if ~isfile(fl), return; end
        righe = splitlines(string(fileread(fl)));
        for r = righe.'
            v = str2double(split(strtrim(r)));
            if numel(v) == 5 && all(~isnan(v)), b(end + 1, :) = v(:).'; end %#ok<AGROW>
        end
    end

    function mostra()
        S.muto = true;
        delete(S.roi(isvalid(S.roi)));
        S.roi = images.roi.Rectangle.empty;
        cla(ax);
        S.muto = false;
        if isempty(S.foto) || S.k < 1
            S.img = [];
            text(ax, 0.5, 0.5, {'Nessuna foto in', cImg, '', 'Scattatele con ACQUISISCI_DATI', ...
                '(telefono in modalita'' Dati), poi premete "Aggiorna elenco foto".'}, ...
                'HorizontalAlignment', 'center', 'Units', 'normalized', 'Interpreter', 'none');
            info.Text = '';
            elencoBox.Items = {};
            return
        end
        S.img = imread(fullfile(cImg, S.foto(S.k)));
        imshow(S.img, 'Parent', ax);
        [h, w, ~] = size(S.img);
        b = leggiBox(S.foto(S.k));
        for i = 1:size(b, 1)
            c = b(i, 1);
            pos = [(b(i, 2) - b(i, 4) / 2) * w, (b(i, 3) - b(i, 5) / 2) * h, b(i, 4) * w, b(i, 5) * h];
            S.muto = true;
            nuovoRoi(pos, c);
            S.muto = false;
        end
        aggiornaBox();
    end

    function r = nuovoRoi(pos, c)
        nomeC = "classe " + c;
        if c + 1 <= numel(S.classi), nomeC = S.classi(c + 1); end
        r = images.roi.Rectangle(ax, 'Position', pos, 'Label', nomeC, ...
            'Color', colori(mod(c, 12) + 1, :), 'LabelVisible', 'on', 'UserData', c, 'FaceAlpha', 0.08);
        addlistener(r, 'ROIMoved', @(~, ~) salva());
        addlistener(r, 'DeletingROI', @(src, ~) salva(src));
        S.roi(end + 1) = r;
    end

    function disegna()
        if isempty(S.img), return; end
        if isempty(S.classi)
            uialert(f, 'Prima aggiungete una classe (a destra, "Nuova classe").', 'Etichetta');
            return
        end
        c = find(S.classi == string(dd.Value), 1) - 1;
        r = drawrectangle(ax, 'Color', colori(mod(c, 12) + 1, :), 'Label', S.classi(c + 1), ...
            'LabelVisible', 'on', 'UserData', c, 'FaceAlpha', 0.08);
        if ~isvalid(r) || isempty(r.Position) || any(r.Position(3:4) < 3)
            if isvalid(r), delete(r); end
            return
        end
        addlistener(r, 'ROIMoved', @(~, ~) salva());
        addlistener(r, 'DeletingROI', @(src, ~) salva(src));
        S.roi(end + 1) = r;
        salva();
    end

    function salva(escludi)
        if isempty(S.img) || S.muto, return; end
        if nargin < 1, escludi = []; end
        [h, w, ~] = size(S.img);
        ok = isvalid(S.roi);
        if ~isempty(escludi), ok = ok & S.roi ~= escludi; end
        S.roi = S.roi(ok);
        [~, n] = fileparts(S.foto(S.k));
        fl = fullfile(cLbl, n + ".txt");
        if isempty(S.roi)
            if isfile(fl), delete(fl); end
        else
            fid = fopen(fl, 'w');
            for r = S.roi
                p = r.Position;
                x1 = max(p(1), 0); y1 = max(p(2), 0);
                x2 = min(p(1) + p(3), w); y2 = min(p(2) + p(4), h);
                fprintf(fid, '%d %.6f %.6f %.6f %.6f\n', r.UserData, (x1 + x2) / 2 / w, (y1 + y2) / 2 / h, ...
                    (x2 - x1) / w, (y2 - y1) / h);
            end
            fclose(fid);
        end
        aggiornaBox();
        aggiornaLista();
    end

    function aggiornaBox()
        S.roi = S.roi(isvalid(S.roi));
        voci = strings(numel(S.roi), 1);
        for i = 1:numel(S.roi), voci(i) = sprintf('%d. %s', i, S.roi(i).Label); end
        elencoBox.Items = cellstr(voci);
        elencoBox.ItemsData = 1:numel(S.roi);
        info.Text = sprintf('Foto %d di %d  -  %d riquadri', S.k, numel(S.foto), numel(S.roi));
    end

    function evidenzia()
        for i = 1:numel(S.roi), S.roi(i).Selected = isequal(elencoBox.Value, i); end
    end

    function eliminaBox()
        sel = find(arrayfun(@(r) r.Selected, S.roi), 1);
        if isempty(sel) && ~isempty(elencoBox.Value), sel = elencoBox.Value; end
        if isempty(sel) || sel > numel(S.roi), return; end
        r = S.roi(sel);
        S.roi(sel) = [];
        delete(r);
        salva();
    end

    function aggiungiClasse()
        n = strtrim(string(nuova.Value));
        if n == "", return; end
        if ~any(strcmpi(S.classi, n))
            S.classi(end + 1, 1) = n;
            writelines(S.classi, fClassi);
        end
        nuova.Value = '';
        aggiornaClassi();
        dd.Value = char(S.classi(strcmpi(S.classi, n)));
    end

    function vaiA(k)
        if isempty(S.foto), return; end
        S.k = min(max(k, 1), numel(S.foto));
        lista.Value = S.k;
        mostra();
    end

    function aggiornaFoto()
        S.foto = elencoFoto();
        if S.k < 1 && ~isempty(S.foto), S.k = 1; end
        S.k = min(S.k, numel(S.foto));
        aggiornaLista();
        mostra();
    end

    function eliminaFoto()
        if isempty(S.foto), return; end
        if ~strcmp(uiconfirm(f, sprintf('Eliminare %s e i suoi riquadri?', S.foto(S.k)), 'Elimina foto', ...
                'Options', {'Elimina', 'Annulla'}, 'DefaultOption', 2), 'Elimina'), return; end
        [~, n] = fileparts(S.foto(S.k));
        delete(fullfile(cImg, S.foto(S.k)));
        if isfile(fullfile(cLbl, n + ".txt")), delete(fullfile(cLbl, n + ".txt")); end
        aggiornaFoto();
    end

    function tasto(~, e)
        switch e.Key
            case 'r', disegna();
            case 'rightarrow', vaiA(S.k + 1);
            case 'leftarrow', vaiA(S.k - 1);
            case {'delete', 'backspace'}, eliminaBox();
        end
    end

    function insegnaModello()
        r = inputdlg({'Nome del nuovo modello', ...
            ['Altre classi da nomi in inglese, separate da virgola (facoltativo)' newline ...
             'es. hard hat, work gloves'], 'Foto al massimo per classe'}, ...
            'Insegna al modello', [1 60; 1 60; 1 20], {'mio_modello', '', '30'});
        if isempty(r), return; end
        d = uiprogressdlg(f, 'Title', 'Insegna al modello', 'Message', ...
            'Calcolo le impronte delle classi dalle foto...', 'Indeterminate', 'on');
        try
            testo = strtrim(split(string(r{2}), ","));
            testo = testo(testo ~= "");
            insegna(string(r{1}), Testo = testo, Dati = cartella, MaxFoto = str2double(r{3}));
            close(d);
            uialert(f, sprintf(['Modello "%s" creato.\nUsatelo con Riconoscitore("%s") oppure ' ...
                'sceglietelo nel blocco Riconoscitore (campo Modello).'], r{1}, r{1}), 'Fatto', 'Icon', 'success');
        catch err
            close(d);
            uialert(f, err.message, 'Non riesco a creare il modello');
        end
    end
end
