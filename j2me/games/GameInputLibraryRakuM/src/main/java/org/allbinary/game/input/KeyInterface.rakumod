# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyInterface;

role org::allbinary::game::input::KeyInterface {
}

class org::allbinary::game::input::KeyInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_KeyInterface;
        $jci_KeyInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::game::input::KeyInterface', org::allbinary::game::input::KeyInterface);
JR.register('org::allbinary::game::input::KeyInterface_jstatics', org::allbinary::game::input::KeyInterface_jstatics);
#jdeclare: keyPressed_1 keyReleased_1 keyPressedByDevice_2 keyReleasedByDevice_2

