<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description texte="" courant="LIRE tab[i]"/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2para="" F2defaut="" F2etat="inactif" F2lignes=""/>
    <repere repetat="inactif" repcode="-10#10#-10#10#2#2"/>
    <param totalBoucles="5000000" epaisseurLigne="2" nbDecimales="8" arrondiAuto="vrai" totalAffichages="1000" epaisseurPoint="2" maxBoucle="500000"/>
    <item code="200#declarationfonctions" algoitem="FONCTIONS_UTILISEES"/>
    <item code="100#declarationsvariables" algoitem="VARIABLES">
        <item code="1#NOMBRE#n" algoitem="n EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#i" algoitem="i EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#j" algoitem="j EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#somme" algoitem="somme EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#moyenne" algoitem="moyenne EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#posmin" algoitem="posmin EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#posmax" algoitem="posmax EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#min" algoitem="min EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#max" algoitem="max EST_DU_TYPE NOMBRE"/>
        <item code="1#LISTE#tab" algoitem="tab EST_DU_TYPE LISTE"/>
        <item code="1#NOMBRE#temp" algoitem="temp EST_DU_TYPE NOMBRE"/>
    </item>
    <item code="101#debutalgo" algoitem="DEBUT_ALGORITHME">
        <item code="4#entrer la valeur de n#0" algoitem="AFFICHER &quot;entrer la valeur de n&quot;"/>
        <item code="2#n#pasliste" algoitem="LIRE n"/>
        <item code="5#somme#0#pasliste" algoitem="somme PREND_LA_VALEUR 0"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="2#tab#i" algoitem="LIRE tab[i]"/>
            <item code="5#somme#somme+tab[i]#pasliste" algoitem="somme PREND_LA_VALEUR somme+tab[i]"/>
            <item code="6#i=0" algoitem="SI (i=0) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#min#tab[i]#pasliste" algoitem="min PREND_LA_VALEUR tab[i]"/>
                <item code="5#max#tab[i]#pasliste" algoitem="max PREND_LA_VALEUR tab[i]"/>
                <item code="5#posmin#0#pasliste" algoitem="posmin PREND_LA_VALEUR 0"/>
                <item code="5#posmax#0#pasliste" algoitem="posmax PREND_LA_VALEUR 0"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
                <item code="9#sinon" algoitem="SINON">
                    <item code="10#debutsinon" algoitem="DEBUT_SINON"/>
                    <item code="6#tab[i]&lt;min" algoitem="SI (tab[i]&lt;min) ALORS">
                        <item code="7#debutsi" algoitem="DEBUT_SI"/>
                        <item code="5#min#tab[i]#pasliste" algoitem="min PREND_LA_VALEUR tab[i]"/>
                        <item code="5#posmin#i#pasliste" algoitem="posmin PREND_LA_VALEUR i"/>
                        <item code="6#tab[i]>max" algoitem="SI (tab[i]>max) ALORS">
                            <item code="7#debutsi" algoitem="DEBUT_SI"/>
                            <item code="5#max#tab[i]#pasliste" algoitem="max PREND_LA_VALEUR tab[i]"/>
                            <item code="5#posmax#i#pasliste" algoitem="posmax PREND_LA_VALEUR i"/>
                            <item code="8#finsi" algoitem="FIN_SI"/>
                        </item>
                        <item code="8#finsi" algoitem="FIN_SI"/>
                    </item>
                    <item code="11#finsinon" algoitem="FIN_SINON"/>
                </item>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="5#moyenne#somme/n#pasliste" algoitem="moyenne PREND_LA_VALEUR somme/n"/>
        <item code="12#i#o#n-1" algoitem="POUR i ALLANT_DE o A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="12#j#i+1#n" algoitem="POUR j ALLANT_DE i+1 A n">
                <item code="13#debutpour" algoitem="DEBUT_POUR"/>
                <item code="6#tab[i]>tab[j]" algoitem="SI (tab[i]>tab[j]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#temp#tab[i]#pasliste" algoitem="temp PREND_LA_VALEUR tab[i]"/>
                    <item code="5#tab#tab[j]#i" algoitem="tab[i] PREND_LA_VALEUR tab[j]"/>
                    <item code="5#tab#temp#j" algoitem="tab[j] PREND_LA_VALEUR temp"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="14#finpour" algoitem="FIN_POUR"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#la somme#0" algoitem="AFFICHER &quot;la somme&quot;"/>
        <item code="4#la moyenne#0" algoitem="AFFICHER &quot;la moyenne&quot;"/>
        <item code="4#minimum#0" algoitem="AFFICHER &quot;minimum&quot;"/>
        <item code="4#maximum#0" algoitem="AFFICHER &quot;maximum&quot;"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="4#entrer une valeur#0" algoitem="AFFICHER &quot;entrer une valeur&quot;"/>
            <item code="2#tab#i" algoitem="LIRE tab[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="12#i#n-1#0" algoitem="POUR i ALLANT_DE n-1 A 0">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="4#entrer une valeur#0" algoitem="AFFICHER &quot;entrer une valeur&quot;"/>
            <item code="2#tab#i" algoitem="LIRE tab[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
    </item>
    <item code="102#finalgo" algoitem="FIN_ALGORITHME"/>
</Algo>
