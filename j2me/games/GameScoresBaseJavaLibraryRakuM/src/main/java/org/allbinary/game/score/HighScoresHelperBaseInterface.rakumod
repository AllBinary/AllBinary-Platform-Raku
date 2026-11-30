# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresResultsListener;
my $jci_HighScoresHelperBaseInterface;

role org::allbinary::game::score::HighScoresHelperBaseInterface does org::allbinary::game::score::HighScoresResultsListener {
}

class org::allbinary::game::score::HighScoresHelperBaseInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HighScoresHelperBaseInterface;
        $jci_HighScoresHelperBaseInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::game::score::HighScoresHelperBaseInterface', org::allbinary::game::score::HighScoresHelperBaseInterface);
JR.register('org::allbinary::game::score::HighScoresHelperBaseInterface_jstatics', org::allbinary::game::score::HighScoresHelperBaseInterface_jstatics);
#jdeclare: setSelectedHighScores_1 getHighScoresArray_0 getSelectedHighScores_0

