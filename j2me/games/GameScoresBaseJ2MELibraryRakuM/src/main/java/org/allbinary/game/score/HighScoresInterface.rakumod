# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScoresInterface;

role org::allbinary::game::score::HighScoresInterface {
}

class org::allbinary::game::score::HighScoresInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HighScoresInterface;
        $jci_HighScoresInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::game::score::HighScoresInterface', org::allbinary::game::score::HighScoresInterface);
JR.register('org::allbinary::game::score::HighScoresInterface_jstatics', org::allbinary::game::score::HighScoresInterface_jstatics);
#jdeclare: getList_0 addHighScore_1 getTotal_0 isBestScore_1

