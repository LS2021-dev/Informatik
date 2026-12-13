leitet(curie, zentralmanagement).
leitet(dalton, fertigung).
leitet(nobel, entwicklung).
leitet(pauling, buchhaltung).

mitarbeiter(boyle, fertigung).

direkt_übergeordnet(zentralmanagement, fertigung).
direkt_übergeordnet(zentralmanagement, entwicklung).
direkt_übergeordnet(zentralmanagement, buchhaltung).

übergeordnet(X, Y):-
    direkt_übergeordnet(X, Y);
    direkt_übergeordnet(X, Z),
    übergeordnet(Z, Y).

vorgesetzt(PERSON_A, PERSON_B):-
    leitet(PERSON_A, ABTEILUNG),
    mitarbeiter(PERSON_B, ABTEILUNG);
    
    leitet(PERSON_A, ABTEILUNG_A),
    (mitarbeiter(PERSON_B, ABTEILUNG_B); leitet(PERSON_B, ABTEILUNG_B)),
    übergeordnet(ABTEILUNG_A, ABTEILUNG_B).
