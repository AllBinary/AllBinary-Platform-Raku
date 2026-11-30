# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScoreableInterface;

role org::allbinary::game::score::ScoreableInterface {
}

class org::allbinary::game::score::ScoreableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ScoreableInterface;
        $jci_ScoreableInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::game::score::ScoreableInterface', org::allbinary::game::score::ScoreableInterface);
JR.register('org::allbinary::game::score::ScoreableInterface_jstatics', org::allbinary::game::score::ScoreableInterface_jstatics);
#jdeclare: getPoints_0 addPoints_1 removePoints_1

