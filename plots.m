%%%%%%%%%%%%%%%%%%%%%%%%%% Plots for variation of MSD parameter a for bacterial and protists strains %%%%%%%%%%%%%%%%%%%%%%%%%%
%{
names = {'{\it Escherichia coli}, ~4.83 Mbp','{\it Bacillus subtilis}, ~4.17 Mbp',...
    '{\it Staphylococcus aureus}, ~2.83 Mbp','{\it Enterococcus faecalis}, ~2.78 Mbp'};
msd = [1820, 1816, 1811, 1791, 1927, 1932, 1927, 1928, 2102, 2081, 2127, 2134, 2306, 2301, 2299, 2322];
bac = [ones(1,4) 2 2 2 2 3 3 3 3 4 4 4 4];

C = {'g','r','k','b'};
figure(1)
hold on;
labels = {'Gene A', 'Gene B', 'Gene C', 'Gene D'};
for g = 1:4
  idx = (g-1)*4 + 1: g*4;
  h(g) = scatter(bac(idx),msd(idx),60,C{g},'filled');
  text(bac(idx) + 0.08, msd(idx), labels, 'FontSize', 9, 'VerticalAlignment', 'middle');
endfor

ylabel('MSD parameter a value','Color',"black",'FontSize',16)
set(gca,'xtick',[1:4],'xticklabel',names,'fontsize',12)
xlim([0 5])
%}
names = {'{\it Escherichia coli}, ~4.83 Mbp','{\it Bacillus subtilis}, ~4.17 Mbp',...
         '{\it Staphylococcus aureus}, ~2.83 Mbp','{\it Enterococcus faecalis}, ~2.78 Mbp'};
msd = [1820, 1816, 1811, 1791, 1927, 1932, 1927, 1928, 2102, 2081, 2127, 2134, 2306, 2301, 2299, 2322];
bac = [ones(1,4) 2 2 2 2 3 3 3 3 4 4 4 4];

% Define 16 unique labels (1 to 4 = E. coli, 5 to 8 = B. subtilis, etc.)
labels = {'IH5',  'K12',  'C31',  'MB51', ...
          'PS832',  'O4',  'UD1022',  'SZMC 6179J', ...
          'MRSA252',  'JP080', 'EDCC5464', 'JKD6004-DR', ...
          'EGM183', 'L15', 'L9', 'N775\_PC7'};

C = {'g','r','k','b'};
figure(1); clf;
hold on;

x_jitter = [-0.12, -0.04, 0.04, 0.12];
min_dy = 18; % Minimum vertical gap between labels

for g = 1:4
  idx = (g-1)*4 + 1 : g*4;
  x_pts = bac(idx) + x_jitter;
  y_pts = msd(idx);
  group_labels = labels(idx); % Selects the 4 unique labels for group g

  h(g) = scatter(x_pts, y_pts, 60, C{g}, 'filled');

  % Sort points bottom-to-top to prevent overlapping labels
  [y_sorted, order] = sort(y_pts);
  y_lbl = y_sorted;
  for k = 2:4
    if (y_lbl(k) - y_lbl(k-1)) < min_dy
      y_lbl(k) = y_lbl(k-1) + min_dy;
    endif
  endfor

  % Restore original order and plot leader lines + unique labels
  y_text(order) = y_lbl;
  for k = 1:4
    plot([x_pts(k), bac(idx(k)) + 0.16], [y_pts(k), y_text(k)], '-', 'Color', [0.6 0.6 0.6]);
    text(bac(idx(k)) + 0.18, y_text(k), group_labels{k}, 'FontSize', 9, 'VerticalAlignment', 'middle');
  endfor
endfor

xlim([0.5, 4.9]);
ylim([1750, 2380]);


ylabel('MSD parameter a value','Color',"black",'FontSize',16)
set(gca,'xtick',[1:4],'xticklabel',names,'fontsize',12)
xlim([0.5, 4.9]);
ylim([1750, 2380]);


names = {'{\it Plasmodium falciparum}, ~23.25 Mbp','{\it Plasmodium chabaudi}, ~19.18 Mbp',...
         '{\it Plasmodium berghei}, ~18.55 Mbp','{\it Toxoplasma gondii}, ~65.08 Mbp'};
msd = [6187 6077 6270 6302 3416 3448 3361 3451 3599 3870 3585 3587 2388 1931 1832 2360];
protist = [ones(1,4) 2 2 2 2 3 3 3 3 4 4 4 4];

% Note: Update these strain names to your protist strains when ready
labels = {'3D7',  'KH1',  'KH2',  'GB4', ...
          'AJ',  'CB',  'DK',  'DS', ...
          'ANKA',  'K173', 'SP11 RLL', 'NK65 ny', ...
          'ME49', 'CTG', 'RH88', 'KU80'};

C = {'g','r','k','b'};
figure(2); clf;
hold on;

x_jitter = [-0.10, -0.03, 0.03, 0.10];
min_dy = 160; % Scaled to your ~4600-unit y-axis (~3.5% of y-range)

for g = 1:4
  idx = (g-1)*4 + 1 : g*4;
  x_pts = protist(idx) + x_jitter;
  y_pts = msd(idx);
  group_labels = labels(idx);

  h(g) = scatter(x_pts, y_pts, 60, C{g}, 'filled');

  % Sort points bottom-to-top and enforce minimum vertical gap
  [y_sorted, order] = sort(y_pts);
  y_lbl = y_sorted;
  for k = 2:4
    if (y_lbl(k) - y_lbl(k-1)) < min_dy
      y_lbl(k) = y_lbl(k-1) + min_dy;
    endif
  endfor

  % Re-center the adjusted stack vertically around the original cluster midpoint
  shift = mean(y_sorted) - mean(y_lbl);
  y_lbl = y_lbl + shift;

  % Restore original order and plot leader lines + unique labels
  y_text(order) = y_lbl;
  for k = 1:4
    plot([x_pts(k), protist(idx(k)) + 0.15], [y_pts(k), y_text(k)], '-', 'Color', [0.6 0.6 0.6]);
    text(protist(idx(k)) + 0.17, y_text(k), group_labels{k}, 'FontSize', 9, 'VerticalAlignment', 'middle');
  endfor
endfor

ylabel('MSD parameter a value', 'Color', 'black', 'FontSize', 16);
set(gca, 'xtick', 1:4, 'xticklabel', names, 'fontsize', 12);
xlim([0.5, 4.8]);
ylim([1500, 6600]);



%{
names = {'{\it Plasmodium falciparum}, ~23.25 Mbp','{\it Plasmodium chabaudi}, ~19.18 Mbp',...
    '{\it Plasmodium berghei}, ~18.55 Mbp','{\it Toxoplasma gondii}, ~65.08 Mbp'};
msd = [6187 6077 6270 6302 3416 3448 3361 3451 3599 3870 3585 3587 2388 1931 1832 2360];
protist = [ones(1,4) 2 2 2 2 3 3 3 3 4 4 4 4];

C = {'b','r','k','g'};
figure(2)
hold on;

for g = 1:4
  idx = (g-1)*4 + 1: g*4;
  h(g) = scatter(protist(idx),msd(idx),60,C{g},'filled');
endfor

ylabel('MSD parameter a value','Color',"black",'FontSize',16)
set(gca,'xtick',[1:4],'xticklabel',names,'fontsize',12)
xlim([0 5])


function plots(DATA1, DATA2)


figure(1)
for i = 1:numel(DATA1)
  hold on
  subplot(2,2,i)
  plot(DATA1{i},'-o','Color','black');
  xlabel('Occurence number','Color','black','FontSize',20); ylabel('Occurence distance','Color','black','FontSize',20)
  %title(wraptitle('Occurence distance vs Occurence number of cysteine codons for {\it Escherichia coli} str. IH5'),'Color',"black",'FontSize',18)
endfor

figure(2)
for i = 1:numel(DATA2)
  hold on
  subplot(2,2,i)
  NewFit(DATA2{i}(2:5000),'{\it Escherichia coli} strain IH5','(whole genome)',[1820 0.0165 30]);
endfor
%}

