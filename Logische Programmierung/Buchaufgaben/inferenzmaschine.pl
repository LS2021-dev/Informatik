gewonnen(matthias, florian).
gewonnen(franz, johannes).
gewonnen(albert, peter).
gewonnen(florian, franz).
gewonnen(johannes, klaus).
gewonnen(peter, stefan).
gewonnen(klaus, albert).

stärkerAls(SPIELER_A, SPIELER_B):-
    gewonnen(SPIELER_A, SPIELER_B);
    gewonnen(SPIELER_A, SPIELER_TMP),
    stärkerAls(SPIELER_TMP, SPIELER_B).
