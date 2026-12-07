function trovate = cerca_parole(testo)
%CERCA_PAROLE  Cerca nel vocabolario le parole (in inglese) che si possono usare come classi.
%   cerca_parole("glass")      -> safety glasses, eyeglasses, wine glass, ...
%   cerca_parole("mask")
%   Le parole trovate si usano con insegna(..., Testo=[...]).
[parole, ~] = yoloe_aperta("vocabolario");
trovate = parole(contains(parole, testo, 'IgnoreCase', true));
if nargout == 0
    if isempty(trovate)
        fprintf('Nessuna parola con "%s". Provate un sinonimo in inglese, o insegnatela con le foto.\n', testo);
    else
        fprintf('%d parole con "%s":\n  %s\n', numel(trovate), testo, strjoin(trovate, ', '));
    end
    clear trovate
end
end
