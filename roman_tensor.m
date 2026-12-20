function result = roman_tensor()
%ROMAN_TENSOR Reconstruct Sym(3) from six dodecahedral face-axis readings.
%
% The six antipodal face pairs of a regular dodecahedron define six unoriented
% icosahedral axes. For a symmetric 3 x 3 tensor S, measure q_i = n_i' S n_i.
% This script derives the axes from roman_abacus.m output and verifies the
% closed reconstruction
%
%   c_i = 5/4 q_i - 1/8 sum(q),   S = sum_i c_i n_i n_i'.

root = fileparts(mfilename('fullpath'));
out = fullfile(root,'output');
data = load(fullfile(out,'roman-abacus-results.mat'));

axes6 = zeros(6,3);
for i = 1:6
    face = data.faces(data.facePairs(i,1),:);
    n = mean(data.vertices(face,:),1);
    axes6(i,:) = n / norm(n);
    % Sign is irrelevant to n*n', but choose a deterministic display hand.
    first = find(abs(axes6(i,:)) > 1e-12,1);
    if axes6(i,first) < 0
        axes6(i,:) = -axes6(i,:);
    end
end
axes6 = sortrows(axes6,[1 2 3]);

P = zeros(3,3,6);
for i = 1:6
    P(:,:,i) = axes6(i,:).' * axes6(i,:);
end

G = zeros(6);
for i = 1:6
    for j = 1:6
        G(i,j) = trace(P(:,:,i) * P(:,:,j));
    end
end
targetG = (4/5)*eye(6) + (1/5)*ones(6);
assert(max(abs(G-targetG),[],'all') < 1e-12, ...
    'Six projector Gram body is not diag 1 / off-diagonal 1/5.');

% Frobenius-isometric coordinates for Sym(3).
B = zeros(6);
for i = 1:6
    n = axes6(i,:);
    B(i,:) = [n(1)^2, n(2)^2, n(3)^2, ...
        sqrt(2)*n(1)*n(2), sqrt(2)*n(1)*n(3), sqrt(2)*n(2)*n(3)];
end
assert(rank(B,1e-12) == 6,'Directional measurement map must have rank six.');

S = [1 2 3; 2 5 7; 3 7 11];
q = zeros(6,1);
for i = 1:6
    q(i) = axes6(i,:) * S * axes6(i,:).';
end
c = (5/4)*q - (1/8)*sum(q)*ones(6,1);
Srec = zeros(3);
for i = 1:6
    Srec = Srec + c(i)*P(:,:,i);
end
assert(norm(Srec-S,'fro') < 1e-12,'Tensor reconstruction failed.');

gramEigenvalues = sort(eig(G)).';
assert(max(abs(gramEigenvalues - [0.8 0.8 0.8 0.8 0.8 2])) < 1e-12, ...
    'Unexpected projector-frame eigenvalues.');
conditionB = cond(B);
assert(abs(conditionB-sqrt(5/2)) < 1e-12, ...
    'Unexpected measurement-map condition number.');

% Directional visualization.
fig = figure('Visible','off','Color','w','Position',[100 100 920 760]);
ax = axes(fig,'Position',[0.08 0.10 0.84 0.82]); hold(ax,'on');
colors = lines(6);
for i = 1:6
    n = axes6(i,:);
    plot3(ax,[-n(1) n(1)],[-n(2) n(2)],[-n(3) n(3)], ...
        '-','Color',colors(i,:),'LineWidth',3);
    scatter3(ax,n(1),n(2),n(3),80,colors(i,:),'filled');
    scatter3(ax,-n(1),-n(2),-n(3),80,colors(i,:),'filled');
    text(ax,1.12*n(1),1.12*n(2),1.12*n(3),sprintf('q_%d',i), ...
        'Color','k','FontWeight','bold','HorizontalAlignment','center');
end
[x,y,z] = sphere(40);
surf(ax,x,y,z,'FaceAlpha',0.06,'EdgeAlpha',0.06,'FaceColor',[0.2 0.4 0.8]);
axis(ax,'equal','off'); view(ax,35,24); grid(ax,'off');
title(ax,'Six dodecahedral face axes reconstruct Sym(3)','Color','k', ...
    'FontSize',19,'FontWeight','bold');
annotation(fig,'textbox',[0.10 0.02 0.80 0.07], ...
    'String','q_i = n_i^T S n_i   ·   rank 6   ·   cond(B) = sqrt(5/2)', ...
    'HorizontalAlignment','center','EdgeColor','none','Color','k', ...
    'FontSize',14,'FontWeight','bold');
print(fig,fullfile(out,'tensor-six-axes.png'),'-dpng','-r220');
close(fig);

fid = fopen(fullfile(out,'TENSOR-REPORT.txt'),'w');
cleanup = onCleanup(@() fclose(fid));
fprintf(fid,'Roman Tensor exact directional-frame report\n');
fprintf(fid,'axes=\n%s\n',mat2str(axes6,15));
fprintf(fid,'projector Gram=\n%s\n',mat2str(G,15));
fprintf(fid,'Gram eigenvalues=%s\n',mat2str(gramEigenvalues,15));
fprintf(fid,'rank(B)=%d\n',rank(B,1e-12));
fprintf(fid,'cond(B)=%.15g\n',conditionB);
fprintf(fid,'expected cond=sqrt(5/2)=%.15g\n',sqrt(5/2));
fprintf(fid,'sample S=\n%s\n',mat2str(S));
fprintf(fid,'readings q=%s\n',mat2str(q.',15));
fprintf(fid,'coefficients c=%s\n',mat2str(c.',15));
fprintf(fid,'reconstructed S=\n%s\n',mat2str(Srec,15));
fprintf(fid,'frobenius error=%.15g\n',norm(Srec-S,'fro'));

result = struct('axes',axes6,'projectors',P,'gram',G,'measurement',B, ...
    'gramEigenvalues',gramEigenvalues,'condition',conditionB,'sampleTensor',S, ...
    'readings',q,'coefficients',c,'reconstructed',Srec);
save(fullfile(out,'roman-tensor-results.mat'),'-struct','result');
disp(fileread(fullfile(out,'TENSOR-REPORT.txt')));
end
