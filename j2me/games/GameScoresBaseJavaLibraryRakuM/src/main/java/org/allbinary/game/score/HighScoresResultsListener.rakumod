# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScoresResultsListener;

role org::allbinary::game::score::HighScoresResultsListener {
}

class org::allbinary::game::score::HighScoresResultsListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HighScoresResultsListener;
        $jci_HighScoresResultsListener = True;
    }
    
}


JR.register('org::allbinary::game::score::HighScoresResultsListener', org::allbinary::game::score::HighScoresResultsListener);
JR.register('org::allbinary::game::score::HighScoresResultsListener_jstatics', org::allbinary::game::score::HighScoresResultsListener_jstatics);
#jdeclare: setHighScoresArray_1

