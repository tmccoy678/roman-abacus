function gifPath = roman_abacus_gif()
%ROMAN_ABACUS_GIF Render the checked quotient carrier as an animated GIF.

root = fileparts(mfilename('fullpath'));
out = fullfile(root,'output');
data = load(fullfile(out,'roman-abacus-results.mat'));
gifPath = fullfile(out,'roman-abacus.gif');
tmp = fullfile(out,'.roman-abacus-frame.png');

facePairId = zeros(12,1);
for i = 1:size(data.facePairs,1)
    facePairId(data.facePairs(i,:)) = i;
end
vertexPairId = zeros(20,1);
for i = 1:size(data.vertexPairs,1)
    vertexPairId(data.vertexPairs(i,:)) = i;
end

colors = [
    0.05 0.35 0.70
    0.00 0.60 0.58
    0.92 0.65 0.08
    0.82 0.28 0.16
    0.48 0.28 0.72
    0.18 0.60 0.30];

fig = figure('Visible','off','Color','w','Position',[100 100 900 760]);
frames = 48;
for frame = 1:frames
    clf(fig);
    ax = axes(fig,'Position',[0.07 0.12 0.86 0.80]);
    patch(ax,'Vertices',data.vertices,'Faces',data.faces, ...
        'FaceVertexCData',colors(facePairId,:), 'FaceColor','flat', ...
        'FaceAlpha',0.74,'EdgeColor',[0.08 0.08 0.08],'LineWidth',1.3);
    hold(ax,'on');
    scatter3(ax,data.vertices(:,1),data.vertices(:,2),data.vertices(:,3), ...
        58,[0.05 0.05 0.05],'filled');
    for i = 1:size(data.vertices,1)
        p = 1.13*data.vertices(i,:);
        text(ax,p(1),p(2),p(3),sprintf('%d',vertexPairId(i)), ...
            'Color','k','FontSize',9,'FontWeight','bold', ...
            'HorizontalAlignment','center');
    end
    axis(ax,'equal','off');
    xlim(ax,[-2.35 2.35]); ylim(ax,[-2.35 2.35]); zlim(ax,[-2.35 2.35]);
    view(ax,25 + 360*(frame-1)/frames,18 + 4*sin(2*pi*(frame-1)/frames));
    camlight(ax,'headlight'); lighting(ax,'gouraud');
    title(ax,'Roman Abacus','Color','k','FontSize',23,'FontWeight','bold');
    annotation(fig,'textbox',[0.12 0.035 0.76 0.07], ...
        'String','6 registers  ·  10 pirouette states  ·  15 couplings', ...
        'HorizontalAlignment','center','EdgeColor','none','Color','k', ...
        'FontSize',15,'FontWeight','bold');
    write_frame(fig,tmp,gifPath,frame==1,0.09);
end

% Quotient-graph landing.
clf(fig);
subplot(1,2,1);
p1 = plot(graph(data.petersen),'Layout','circle','NodeLabel',{}, ...
    'LineWidth',1.6,'MarkerSize',8,'NodeColor',[0.05 0.40 0.75], ...
    'EdgeColor',[0.18 0.18 0.18]);
set(gca,'Color','w','XColor','k','YColor','k'); axis equal off;
for i = 1:numel(p1.XData)
    text(1.10*p1.XData(i),1.10*p1.YData(i),sprintf('v%d',i), ...
        'Color','k','FontWeight','bold','HorizontalAlignment','center');
end
title('10 states · Petersen','Color','k','FontSize',16);
subplot(1,2,2);
p2 = plot(graph(data.dualK6),'Layout','circle','NodeLabel',{}, ...
    'LineWidth',1.6,'MarkerSize',8,'NodeColor',[0.82 0.28 0.16], ...
    'EdgeColor',[0.18 0.18 0.18]);
set(gca,'Color','w','XColor','k','YColor','k'); axis equal off;
for i = 1:numel(p2.XData)
    text(1.10*p2.XData(i),1.10*p2.YData(i),sprintf('f%d',i), ...
        'Color','k','FontWeight','bold','HorizontalAlignment','center');
end
title('6 registers · K_6','Color','k','FontSize',16);
annotation(fig,'textbox',[0.12 0.035 0.76 0.07], ...
    'String','antipodal quotient  ·  every pairwise coupling retained', ...
    'HorizontalAlignment','center','EdgeColor','none','Color','k', ...
    'FontSize',14,'FontWeight','bold');
write_frame(fig,tmp,gifPath,false,2.1);

% Incidence-carrier landing.
clf(fig);
ax = axes(fig,'Position',[0.10 0.18 0.82 0.68]);
imagesc(ax,data.incidence); colormap(ax,flipud(gray)); axis(ax,'image');
set(ax,'XTick',1:10,'YTick',1:6,'Color','w','XColor','k','YColor','k');
xlabel(ax,'10 antipodal vertex-pair states','Color','k');
ylabel(ax,'6 antipodal face-pair registers','Color','k');
title(ax,'A A^T = 3I + 2J','Color','k','FontSize',20,'FontWeight','bold');
for row = 1:6
    for col = 1:10
        if data.incidence(row,col)
            color = 'w';
        else
            color = 'k';
        end
        text(ax,col,row,num2str(data.incidence(row,col)), ...
            'HorizontalAlignment','center','Color',color,'FontWeight','bold');
    end
end
annotation(fig,'textbox',[0.10 0.045 0.82 0.08], ...
    'String','[1 5 7 11 13 17]  →  10 triple readings  →  exact return', ...
    'HorizontalAlignment','center','EdgeColor','none','Color','k', ...
    'FontSize',14,'FontWeight','bold');
write_frame(fig,tmp,gifPath,false,2.5);

close(fig);
if exist(tmp,'file'), delete(tmp); end
fprintf('GIF: %s\n',gifPath);
end

function write_frame(fig,tmp,gifPath,isFirst,delay)
exportgraphics(fig,tmp,'Resolution',110,'BackgroundColor','white');
rgb = imread(tmp);
[indexed,map] = rgb2ind(rgb,256,'nodither');
if isFirst
    imwrite(indexed,map,gifPath,'gif','LoopCount',Inf,'DelayTime',delay);
else
    imwrite(indexed,map,gifPath,'gif','WriteMode','append','DelayTime',delay);
end
end
