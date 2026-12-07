%% ACQUISISCI_DATI  Scattate col telefono le foto per insegnare oggetti nuovi al modello.
% 1. Premete Run e collegate il telefono (QR code).
% 2. Sul telefono scegliete "Dati" e scattate: ogni foto finisce in
%    il_mio_progetto/dati/images. Bastano 5-10 foto per oggetto, da angolazioni,
%    distanze e sfondi diversi (piu' foto = impronta piu' affidabile).
% 3. Poi aprite ETICHETTA_FOTO per disegnare i riquadri.
% Per fermare: chiudete la figura.

radice = fileparts(mfilename('fullpath'));
if ~isfile(fullfile(radice, 'INIZIA_QUI.m')), radice = fileparts(radice); end
addpath(genpath(radice));
cartella = fullfile(radice, 'il_mio_progetto', 'dati', 'images');
if ~isfolder(cartella), mkdir(cartella); end

if ~exist('tel', 'var') || ~isa(tel, 'Telefono') || ~isvalid(tel)
    tel = Telefono();
end

f = figure('Name', 'Acquisisci dati', 'Color', 'w');
ax = axes(f); axis(ax, 'off');
salvate = 0;
title(ax, 'Sul telefono scegliete "Dati" e scattate');
while isvalid(f)
    [img, info] = tel.snapshot('Nuovo', true, 'Timeout', 1);
    if isempty(img) || ~info.nuovo || info.modo ~= "dati", continue; end

    nome = "foto_" + string(datetime('now', 'Format', 'yyyyMMdd_HHmmss_SSS')) + ".jpg";
    imwrite(img, fullfile(cartella, nome), 'Quality', 95);
    salvate = salvate + 1;
    totale = numel(dir(fullfile(cartella, '*.jpg')));

    tel.inviaRisultato(struct('titolo', sprintf('Foto salvata (%d)', totale), ...
        'dettaglio', sprintf('%d in questa sessione · cartella il_mio_progetto/dati', salvate)));
    if isvalid(f)
        imshow(img, 'Parent', ax);
        title(ax, sprintf('%s  ·  %d foto in totale', nome, totale), 'Interpreter', 'none');
        drawnow limitrate
    end
end
fprintf('%d foto salvate in %s\nOra aprite ETICHETTA_FOTO per disegnare i riquadri.\n', salvate, cartella);
