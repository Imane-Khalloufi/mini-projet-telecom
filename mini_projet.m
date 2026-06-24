%______________________________________________________________
%              - MINI PROJET -                      
%______________________________________________________________


%Misson1:
clear all
close all

% PARAMETRES GENERAUX 
Fe=200000;       %Fréquence d'échantillonnage
Te=1/Fe;        %Période d'échantillonnage
Rb=20000;        %Débit binaire souhaité
N=1000;  %Nombre de bits générés
F1=15000 ;%Fréquence porteuse de l'utilisateur1
F2=45000 ;%Fréquence porteuse de l'utilisateur2

%Q1:

message1='iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii';
message2='iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii';

%Q2:

bits1=str2bin(message1);
bits2=str2bin(message2);
%pour verifier la bonne taille de 480 bits
l1=length(bits1)
l2=length(bits2)

% %Q3:
% 
% MAPPING
%1-QPSK
%-------------------------------------------------------------------------
% Choix de l'ordre de la modulation 
M1 = 4;                

% Regroupement des bits par blocs de log2(M)
Groupes_bits1=reshape(bits1,log2(M1),length(bits1)/log2(M1))

% Passage en valeurs décimales => symboles appartenant à 0, ..., M-1
Symboles_decimaux1=bi2de(Groupes_bits1.')

% Passage aux symboles M-aires, avec moyenne nulle et Mapping de Gray
symboles1=pskmod(Symboles_decimaux1,M1,0,'gray').';
%-------------------------------------------------------------------------

%2/8-PSK

% Choix de l'ordre de la modulation 
M2 = 8;                

% Regroupement des bits par blocs de log2(M)
Groupes_bits2=reshape(bits2,log2(M2),length(bits2)/log2(M2));

% Passage en valeurs décimales => symboles appartenant à 0, ..., M-1
Symboles_decimaux2=bi2de(Groupes_bits2.');

% Passage aux symboles M-aires, avec moyenne nulle et Mapping de Gray
symboles2=pskmod(Symboles_decimaux2,M2,0,'gray').';
%--------------------------------------------------------------------
%Q4:
  % SURECHANTILLONNAGE message1:

    Rs1=Rb/log2(M1);        % Débit symbole                  
    Ns1=Fe/Rs1;             % Facteur de suréchantillonnage  
    somme_Diracs_ponderes1=kron(symboles1,[1 zeros(1,Ns1-1)]);

%_______________________________________________________________________


% Réponse impulsionnelle en racine de cosinus surélevé 
roll_off=0.2;
h1= rcosdesign(roll_off,10,Ns1); 



% Calcul et Tracé de la réponse en fréquence
H1=fft(h1,256);

retard1=(length(h1)-1)/2

Signal1=filter(h1,1,[somme_Diracs_ponderes1 zeros(1,retard1)] );


Signal1=Signal1(retard1+1:end);

m1=length(Signal1)

slot=4800;

% TRACE DU SIGNAL GENERE ET DE SA DSP

% Tracé du signal généré
% figure
echelle_temporelle=[0:Te:(length(Signal1)-1)*Te]; 
plot(echelle_temporelle,Signal1)
% Pour visualiser un morceau de signal
%axis([0 1000*Te -max(Signal1)-0.5 max(Signal1)+0.5])
xlabel('Temps (s)')
ylabel('x')
title('Signal généré1')

% Estimation de la densité spectrale de puissance du signal
% (par périodogramme de Welch)
DSP_Signal1=pwelch(Signal1,[],[],[],Fe,'twosided');

%___________________________________________________________________________________________

     % SURECHANTILLONNAGE message2:

    Rs2=Rb/log2(M2);        % Débit symbole                  
    Ns2=Fe/Rs2;             % Facteur de suréchantillonnage  
    somme_Diracs_ponderes2=kron(symboles2,[1 zeros(1,Ns2-1)]);

    % Tracé du la somme de Diracs pondérés par les symboles
figure
echelle_temporelle=[0:Te:(length(somme_Diracs_ponderes2)-1)*Te]; 
plot(echelle_temporelle,somme_Diracs_ponderes2)
% Pour visualiser une partie seulement en temps
%axis([0 1000*Te -max(somme_Diracs_ponderes2)-0.5 max(somme_Diracs_ponderes2)+0.5])
xlabel('Temps (s)')
ylabel('Somme de Diracs pondérés2')
title(['Suréchantillonnage à Ns2 = ', num2str(Ns2)])
% Réponse impulsionnelle en racine de cosinus surélevé 

h2= rcosdesign(roll_off,10,Ns1); 

% Calcul de la réponse en fréquence
H2=fft(h2,256);

% FILTRAGE DE MISE EN FORME (RIF)
Signal2=filter(h2,1,somme_Diracs_ponderes2);



echelle_temporelle=[0:Te:(length(Signal2)-1)*Te]; 

retard2=(length(h2)-1)/2

Signal2=filter(h2,1,[somme_Diracs_ponderes2 zeros(1,retard2)] );


Signal2=Signal2(retard2+1:end);

m2=length(Signal2)



Signalnul=zeros(1,4800);
%transmission de chaque signal dans son slot 
%1er message au 2ème slot,2ème message au 5ème slot

table0=[Signalnul,Signal1,Signalnul,Signalnul,Signalnul];
table1=[Signalnul,Signalnul,Signalnul,Signalnul,Signal2];

t=(0:length(table0)-1)*Te;




%singaux reels:
x2t=real(table1).*cos(2*pi*F2*t)-imag(table1).*sin(2*pi*F2*t);

x1t=real(table0).*cos(2*pi*F1*t)-imag(table0).*sin(2*pi*F1*t);
%visualisation des deux signaux 
figure
plot(t,x1t)
xlabel('Temps')
ylabel('message1')
title('message1 transmis dans sosn slot')
% 
figure

plot(t,x2t,'r-')


xlabel('Temps')
ylabel('message2')
title('message2 transmis dans sosn slot')
% 
figure
%Q-5
%la somme des deux signaux
xt=x1t+x2t;
plot(t,xt,'g-')
xlabel('Temps')
ylabel('somme')
title('somme des messages chacun transmis dans sosn slot')
% 





