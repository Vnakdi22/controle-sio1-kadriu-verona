DEBUT

    AFFICHER "Entrez le montant HT : "
    LIRE montantHT

    SI montantHT < 100 ALORS
        tauxRemise = 0
    SINON SI montantHT < 500 ALORS
        tauxRemise = 0.05
    SINON
        tauxRemise = 0.10
    FIN SI

    remise = montantHT * tauxRemise
    netHT = montantHT - remise
    TVA = netHT * 0.20
    TTC = netHT + TVA

    AFFICHER "Remise : ", remise
    AFFICHER "Montant net HT : ", netHT
    AFFICHER "TVA : ", TVA
    AFFICHER "Montant TTC : ", TTC

FIN


## Algorithme 2 - Statistiques sur les notes

DEBUT

    notes = [12, 8.5, 15, 10, 17, 6]

    somme = 0
    minimum = notes[0]
    maximum = notes[0]
    compteur = 0

    POUR CHAQUE note DANS notes FAIRE

        somme = somme + note

        SI note < minimum ALORS
            minimum = note
        FIN SI

        SI note > maximum ALORS
            maximum = note
        FIN SI

        SI note >= 10 ALORS
            compteur = compteur + 1
        FIN SI

    FIN POUR

    moyenne = somme / 6

    AFFICHER "Moyenne : ", moyenne
    AFFICHER "Note la plus basse : ", minimum
    AFFICHER "Note la plus haute : ", maximum
    AFFICHER "Nombre de notes supérieures ou égales à 10 : ", compteur

FIN


## Algorithme 3 - Compter les voyelles

DEBUT

    AFFICHER "Entrez une phrase : "
    LIRE phrase

    voyelles = "aeiouy"
    compteur = 0

    POUR i DE 0 A longueur(phrase) - 1 FAIRE

        lettre = minuscule(phrase[i])

        SI lettre appartient à voyelles ALORS
            compteur = compteur + 1
        FIN SI

    FIN POUR

    AFFICHER "Nombre de voyelles : ", compteur

FIN