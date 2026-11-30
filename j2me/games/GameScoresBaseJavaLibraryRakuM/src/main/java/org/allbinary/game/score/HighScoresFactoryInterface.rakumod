# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScoresFactoryInterface;

role org::allbinary::game::score::HighScoresFactoryInterface {
}

class org::allbinary::game::score::HighScoresFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HighScoresFactoryInterface;
        $jci_HighScoresFactoryInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::game::score::HighScoresFactoryInterface', org::allbinary::game::score::HighScoresFactoryInterface);
JR.register('org::allbinary::game::score::HighScoresFactoryInterface_jstatics', org::allbinary::game::score::HighScoresFactoryInterface_jstatics);
#jdeclare: fetchHighScores_2 fetchHighScoresPreload_3 createHighScoresHelper_0

