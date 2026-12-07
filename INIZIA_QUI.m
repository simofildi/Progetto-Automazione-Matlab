%% INIZIA_QUI  Controlla che il PC sia pronto. Premete Run.
% Controlla MATLAB, i toolbox, la rete YOLOE e la rete Wi-Fi,
% e vi dice cosa manca e come rimediare.

radice = fileparts(mfilename('fullpath'));
addpath(genpath(radice));
fprintf('\n===== Controllo del PC =====\n\n');
problemi = 0;

% La rete del kit si apre con il MATLAB che l'ha preparata (R2026b) o piu' recente.
% I Mac con processore Intel usano una versione a parte, che va da R2023b.
minima = "R2026b";
fv = fullfile(radice, 'componenti', 'yoloe', 'versione_matlab.txt');
if isfile(fv), minima = strtrim(string(fileread(fv))); end
if ismac && strcmp(computer('arch'), 'maci64'), minima = "R2023b"; end
if isMATLABReleaseOlderThan(minima)
    fprintf('[!!] MATLAB %s: serve %s o piu'' recente (Home > Help > Check for Updates).\n', ...
        version('-release'), minima);
    problemi = problemi + 1;
else
    fprintf('[ok] MATLAB %s\n', version('-release'));
end

toolbox = {'simulink', 'Simulink'; 'images', 'Image Processing Toolbox'; 'nnet', 'Deep Learning Toolbox'};
for k = 1:size(toolbox, 1)
    if isempty(ver(toolbox{k, 1}))
        fprintf('[!!] Manca %s: installatelo da Home > Add-Ons.\n', toolbox{k, 2});
        problemi = problemi + 1;
    else
        fprintf('[ok] %s\n', toolbox{k, 2});
    end
end

if usejava('jvm')
    fprintf('[ok] Java attivo (serve al collegamento con il telefono)\n');
else
    fprintf(['[!!] Java non trovato (serve al collegamento con il telefono).\n' ...
             '     MATLAB R2026a o piu'' recente: installate "MATLAB Support for OpenJDK" (File Exchange 180823).\n' ...
             '     MATLAB R2025b o precedente: installate Amazon Corretto 11 (su Mac M1/M2/M3 il .pkg aarch64).\n' ...
             '     Poi riavviate MATLAB. Dettagli nel README, Passo 0.\n']);
    problemi = problemi + 1;
end

try
    t0 = tic;
    r = Riconoscitore("oggetti");
    ogg = r.rileva(zeros(480, 640, 3, 'uint8'));
    fprintf('[ok] Riconoscimento pronto (%.1f s). Modelli: %s\n', toc(t0), strjoin(Riconoscitore.modelli(), ', '));
catch e
    fprintf('[!!] Il riconoscimento non parte:\n%s\n', e.message);
    problemi = problemi + 1;
end

try
    jar = fullfile(radice, 'componenti', 'telefono', 'ponte.jar');
    if ~any(strcmp(javaclasspath('-dynamic'), jar)), javaaddpath(jar); end
    ips = javaMethod('indirizzi', 'it.scuola.ponte.Ponte');
    if numel(ips) == 0
        fprintf('[!!] Il PC non e'' collegato a nessuna rete: collegatevi al Wi-Fi.\n');
        problemi = problemi + 1;
    else
        fprintf('[ok] Rete: indirizzo del PC %s\n', char(ips(1)));
    end
catch e
    fprintf('[!!] Componente telefono non caricato: %s\n', e.message);
    problemi = problemi + 1;
end

fprintf('\n');
if problemi == 0
    fprintf('TUTTO PRONTO!  Prossimo passo: aprite PROVA_MATLAB.m (oppure PROVA_SIMULINK.slx) e premete Run.\n\n');
else
    fprintf('%d problema/i da risolvere: vedete i punti [!!] e la guida, Passo 0.\n\n', problemi);
end
