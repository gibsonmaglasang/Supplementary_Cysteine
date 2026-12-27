%%%%%%%%%%%%%%%%%%%%%%%%%% Plots for Occurence number vs Occurence ditance of protist %%%%%%%%%%%%%%%%%%%%%%%%%%
figure(1)
hold on
subplot(2,2,1)
plot(protist1,'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it P. falciparum} str. 3D7'),'Color',"black",'FontSize',18)
subplot(2,2,2)
plot(protist2,'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it P. c. chabaudi} str. AJ'),'Color',"black",'FontSize',18)
subplot(2,2,3)
plot(protist4,'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it P. berghei} str. ANKA'),'Color',"black",'FontSize',18)
subplot(2,2,4)
plot(protist3,'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it T. gondii} str. ME49'),'Color',"black",'FontSize',18)
hold off

figure(2)
hold on
subplot(2,2,1)
plot(protist1(1:1000),'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it P. falciparum} str. 3D7'),'Color',"black",'FontSize',18)
subplot(2,2,2)
plot(protist2(1:1000),'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it P. c. chabaudi} str. AJ'),'Color',"black",'FontSize',18)
subplot(2,2,3)
plot(protist4(1:1000),'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it P. berghei} str. ANKA'),'Color',"black",'FontSize',18)
subplot(2,2,4)
plot(protist3(1:1000),'.','Color','black');
xlabel('Occurrence number','Color',"black",'FontSize',20); ylabel('Occurrence distance','Color',"black",'FontSize',20)
title(wraptitle('Occurrence distance vs Occurrence number of cysteine-forming trinucleotides for {\it T. gondii} str. ME49'),'Color',"black",'FontSize',18)
hold off
