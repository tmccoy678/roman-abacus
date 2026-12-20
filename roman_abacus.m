function result = roman_abacus()
%ROMAN_ABACUS Derive the 6/10/15 antipodal quotient of a dodecahedron.
%
% This exact mathematical candidate does not assert a historical function for
% Roman bronze dodecahedra. It generates the carrier from regular-solid
% geometry, verifies its quotient graphs and incidence design, and demonstrates
% an exact six-register encoder/decoder.

root = fileparts(mfilename('fullpath'));
out = fullfile(root, 'output');
if ~exist(out, 'dir')
    mkdir(out);
end

phi = (1 + sqrt(5)) / 2;
ip = 1 / phi;
s = [-1, 1];

V = zeros(20, 3);
k = 0;
for a = s
    for b = s
        for c = s
            k = k + 1;
            V(k,:) = [a, b, c];
        end
    end
end
for a = s
    for b = s
        k = k + 1; V(k,:) = [0, a*ip, b*phi];
        k = k + 1; V(k,:) = [a*ip, b*phi, 0];
        k = k + 1; V(k,:) = [a*phi, 0, b*ip];
    end
end
V = sortrows(V, [1 2 3]);
n = size(V,1);

delta = reshape(V, [n 1 3]) - reshape(V, [1 n 3]);
D = sqrt(sum(delta.^2, 3));
tol = 1e-9;
edgeLength = min(D(D > tol));
adj = abs(D - edgeLength) < tol;
[eu, ev] = find(triu(adj, 1));
E = sortrows([eu, ev]);
assert(size(E,1) == 30, 'Expected 30 dodecahedral edges.');

% Discover the twelve pentagonal supporting faces rather than entering them.
candidates = nchoosek(1:n, 5);
F = zeros(0,5);
for r = 1:size(candidates,1)
    idx = candidates(r,:);
    sub = adj(idx, idx);
    if any(sum(sub,2) ~= 2) || nnz(triu(sub,1)) ~= 5
        continue
    end
    P = V(idx,:);
    center = mean(P,1);
    [~,S,W] = svd(P - center, 0);
    if S(3,3) > tol
        continue
    end
    normal = W(:,3);
    signed = (V - center) * normal;
    outside = setdiff(1:n, idx);
    if all(signed(outside) >= -tol) || all(signed(outside) <= tol)
        F(end+1,:) = idx; %#ok<AGROW>
    end
end
F = sortrows(unique(F, 'rows'));
assert(size(F,1) == 12, 'Expected 12 dodecahedral faces.');

% Order each pentagon cyclically for plotting.
Fplot = zeros(size(F));
for f = 1:size(F,1)
    Fplot(f,:) = cyclic_face_order(F(f,:), adj);
end

oppV = zeros(n,1);
for i = 1:n
    j = find(vecnorm(V + V(i,:), 2, 2) < tol, 1);
    assert(~isempty(j), 'Missing antipodal vertex.');
    oppV(i) = j;
end
[vertexPairId, vertexPairs] = pair_ids(oppV);
assert(size(vertexPairs,1) == 10, 'Expected 10 antipodal vertex pairs.');

oppE = zeros(size(E,1),1);
for i = 1:size(E,1)
    target = sort([oppV(E(i,1)), oppV(E(i,2))]);
    oppE(i) = find(E(:,1) == target(1) & E(:,2) == target(2), 1);
end
[edgePairId, edgePairs] = pair_ids(oppE);
assert(size(edgePairs,1) == 15, 'Expected 15 antipodal edge pairs.');

oppF = zeros(size(F,1),1);
for i = 1:size(F,1)
    target = sort(oppV(F(i,:)))';
    oppF(i) = find(all(F == target, 2), 1);
end
[facePairId, facePairs] = pair_ids(oppF);
assert(size(facePairs,1) == 6, 'Expected 6 antipodal face pairs.');

% Six face-pair registers by ten vertex-pair triple states.
A = zeros(6,10);
for fp = 1:6
    faceVertices = unique(F(facePairs(fp,:),:));
    for vp = 1:10
        A(fp,vp) = any(ismember(vertexPairs(vp,:), faceVertices));
    end
end
assert(all(sum(A,2) == 5), 'Each face-pair register must meet five vertex pairs.');
assert(all(sum(A,1) == 3), 'Each vertex-pair state must meet three face pairs.');
gram = A*A.';
assert(isequal(gram, 3*eye(6) + 2*ones(6)), 'Incidence Gram identity failed.');

% Hemi-dodecahedron skeleton: antipodal edge quotient on ten vertices.
Q = zeros(10);
for ep = 1:15
    edge = E(edgePairs(ep,1),:);
    a = vertexPairId(edge(1));
    b = vertexPairId(edge(2));
    Q(a,b) = 1; Q(b,a) = 1;
end
assert(nnz(triu(Q,1)) == 15 && all(sum(Q,2) == 3), ...
    'Petersen quotient must be cubic with 10 vertices and 15 edges.');
petersenSpectrum = sort(real(eig(Q))).';
expectedSpectrum = [-2 -2 -2 -2 1 1 1 1 1 3];
assert(max(abs(petersenSpectrum - expectedSpectrum)) < 1e-9, ...
    'Quotient spectrum does not match the Petersen graph.');

% Dual quotient graph on six face pairs. Every pair must share an edge: K6.
K6 = zeros(6);
for e = 1:size(E,1)
    containing = find(sum(ismember(F, E(e,:)), 2) == 2);
    assert(numel(containing) == 2, 'Every edge must meet two faces.');
    a = facePairId(containing(1));
    b = facePairId(containing(2));
    if a ~= b
        K6(a,b) = 1; K6(b,a) = 1;
    end
end
assert(isequal(K6, ones(6)-eye(6)), 'Dual quotient must be K6.');

% Exact register encoding and reconstruction.
x = [1; 5; 7; 11; 13; 17];
y = A.' * x;
xRecovered = (A*y - (2/5)*sum(y)*ones(6,1)) / 3;
assert(isequal(xRecovered, x), 'Exact incidence decoder failed.');

% Enumerate the quotient-design automorphism group on the six registers.
blocks = zeros(10,3);
for j = 1:10
    blocks(j,:) = find(A(:,j)).';
end
blocks = sortrows(sort(blocks,2));
allPerms = perms(1:6);
orders = zeros(0,1);
for i = 1:size(allPerms,1)
    p = allPerms(i,:);
    image = sortrows(sort(p(blocks),2));
    if isequal(image, blocks)
        orders(end+1,1) = permutation_order(p); %#ok<AGROW>
    end
end
assert(numel(orders) == 60, 'Expected 60 quotient-design automorphisms.');
assert(~any(orders == 6), 'Unexpected intrinsic order-six automorphism.');

% Figures.
f1 = figure('Visible','off','Color','w','Position',[100 100 900 760]);
patch('Vertices', V, 'Faces', Fplot, 'FaceVertexCData', facePairId, ...
    'FaceColor','flat','FaceAlpha',0.72,'EdgeColor',[0.15 0.15 0.15], ...
    'LineWidth',1.1);
axis equal off tight; view(32,22); camlight headlight; lighting gouraud;
title('Regular dodecahedron colored by six antipodal face pairs','Color','k');
hold on;
for i = 1:n
    text(1.13*V(i,1),1.13*V(i,2),1.13*V(i,3),sprintf('%d',vertexPairId(i)), ...
        'HorizontalAlignment','center','FontSize',9,'FontWeight','bold','Color','k');
end
print(f1, fullfile(out,'dodecahedron-six-pairs.png'), '-dpng', '-r220');
close(f1);

f2 = figure('Visible','off','Color','w','Position',[100 100 1200 500]);
subplot(1,2,1);
p1 = plot(graph(Q),'Layout','circle','NodeLabel',{}, ...
    'LineWidth',1.4,'MarkerSize',7,'NodeColor',[0.05 0.40 0.75], ...
    'EdgeColor',[0.15 0.15 0.15]);
set(gca,'Color','w','XColor','k','YColor','k');
for i = 1:numel(p1.XData)
    text(1.09*p1.XData(i),1.09*p1.YData(i),sprintf('v%d',i), ...
        'Color','k','FontWeight','bold','HorizontalAlignment','center');
end
title('Hemi-dodecahedron skeleton: Petersen graph','Color','k'); axis equal;
subplot(1,2,2);
p2 = plot(graph(K6),'Layout','circle','NodeLabel',{}, ...
    'LineWidth',1.4,'MarkerSize',7,'NodeColor',[0.75 0.28 0.10], ...
    'EdgeColor',[0.15 0.15 0.15]);
set(gca,'Color','w','XColor','k','YColor','k');
for i = 1:numel(p2.XData)
    text(1.09*p2.XData(i),1.09*p2.YData(i),sprintf('f%d',i), ...
        'Color','k','FontWeight','bold','HorizontalAlignment','center');
end
title('Dual hemi-icosahedron skeleton: K_6','Color','k'); axis equal;
print(f2, fullfile(out,'quotient-graphs.png'), '-dpng', '-r220');
close(f2);

f3 = figure('Visible','off','Color','w');
imagesc(A); colormap(f3, flipud(gray)); axis image;
xlabel('10 antipodal vertex-pair states','Color','k');
ylabel('6 antipodal face-pair registers','Color','k');
title('Roman Abacus incidence carrier A','Color','k');
set(gca,'XTick',1:10,'YTick',1:6,'Color','w','XColor','k','YColor','k');
for row = 1:6
    for col = 1:10
        text(col,row,num2str(A(row,col)),'HorizontalAlignment','center', ...
            'Color', ternary_color(A(row,col)), 'FontWeight','bold');
    end
end
print(f3, fullfile(out,'incidence-carrier.png'), '-dpng', '-r220');
close(f3);

fid = fopen(fullfile(out,'REPORT.txt'),'w');
cleanup = onCleanup(@() fclose(fid));
fprintf(fid,'Roman Abacus exact quotient report\n');
fprintf(fid,'vertices=%d edges=%d faces=%d\n',size(V,1),size(E,1),size(F,1));
fprintf(fid,'antipodal face/vertex/edge pairs=%d/%d/%d\n', ...
    size(facePairs,1),size(vertexPairs,1),size(edgePairs,1));
fprintf(fid,'edge length=%.15g\n',edgeLength);
fprintf(fid,'Petersen spectrum=%s\n',mat2str(petersenSpectrum,12));
fprintf(fid,'A*A''=%s\n',mat2str(gram));
fprintf(fid,'x=%s\n',mat2str(x.'));
fprintf(fid,'encoded y=%s\n',mat2str(y.'));
fprintf(fid,'decoded x=%s\n',mat2str(xRecovered.'));
fprintf(fid,'automorphisms=%d\n',numel(orders));
for order = unique(orders).'
    fprintf(fid,'order %d: %d\n',order,nnz(orders==order));
end
fprintf(fid,'intrinsic order-six automorphism=%d\n',any(orders==6));

result = struct('vertices',V,'edges',E,'faces',Fplot,'vertexPairs',vertexPairs, ...
    'edgePairs',edgePairs,'facePairs',facePairs,'incidence',A, ...
    'petersen',Q,'dualK6',K6,'gram',gram,'x',x,'encoded',y, ...
    'decoded',xRecovered,'automorphismOrders',orders);
save(fullfile(out,'roman-abacus-results.mat'),'-struct','result');

disp(fileread(fullfile(out,'REPORT.txt')));
end

function order = cyclic_face_order(face, adj)
start = min(face);
neighbors = face(adj(start,face));
next = min(neighbors);
order = [start next];
while numel(order) < 5
    candidates = face(adj(order(end),face));
    candidates = setdiff(candidates,order(end-1));
    candidates = setdiff(candidates,order);
    assert(~isempty(candidates),'Could not order pentagonal face.');
    order(end+1) = candidates(1); %#ok<AGROW>
end
end

function [id,pairs] = pair_ids(opposite)
n = numel(opposite);
id = zeros(n,1);
pairs = zeros(0,2);
for i = 1:n
    if id(i) ~= 0
        continue
    end
    j = opposite(i);
    pairs(end+1,:) = sort([i j]); %#ok<AGROW>
    id(i) = size(pairs,1);
    id(j) = size(pairs,1);
end
pairs = sortrows(pairs);
% Rebuild IDs because sortrows may reorder the pair list.
id(:) = 0;
for k = 1:size(pairs,1)
    id(pairs(k,:)) = k;
end
end

function o = permutation_order(p)
n = numel(p);
seen = false(1,n);
o = 1;
for i = 1:n
    if seen(i), continue; end
    j = i; len = 0;
    while ~seen(j)
        seen(j) = true;
        len = len + 1;
        j = p(j);
    end
    o = lcm(o,len);
end
end

function c = ternary_color(v)
if v
    c = [1 1 1];
else
    c = [0 0 0];
end
end
