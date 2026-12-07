function [tela, scala, dx, dy] = letterbox640(img, lato)
%LETTERBOX640  Mette l'immagine dentro un quadrato 640x640 (bordi grigi), come vuole YOLO.
%   [tela, scala, dx, dy] = letterbox640(img)
%   Un punto (x, y) dell'immagine originale sta in (x*scala + dx, y*scala + dy) nella tela.
if nargin < 2, lato = 640; end
if size(img, 3) == 1, img = repmat(img, 1, 1, 3); end
img = im2uint8(img);
[h, w, ~] = size(img);
scala = min(lato / h, lato / w);
nh = floor(h * scala); nw = floor(w * scala);
dx = floor((lato - nw) / 2); dy = floor((lato - nh) / 2);
tela = uint8(114 * ones(lato, lato, 3));
% niente antialias: la rete e' addestrata con il ridimensionamento semplice
tela(dy + (1:nh), dx + (1:nw), :) = imresize(img, [nh nw], 'bilinear', 'Antialiasing', false);
end
