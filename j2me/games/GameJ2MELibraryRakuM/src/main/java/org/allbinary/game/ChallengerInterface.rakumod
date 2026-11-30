# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_ChallengerInterface;

role org::allbinary::game::ChallengerInterface {
}

class org::allbinary::game::ChallengerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ChallengerInterface;
        $jci_ChallengerInterface = True;
    }
    
}


JR.register('org::allbinary::game::ChallengerInterface', org::allbinary::game::ChallengerInterface);
JR.register('org::allbinary::game::ChallengerInterface_jstatics', org::allbinary::game::ChallengerInterface_jstatics);
#jdeclare: setWinner_1

