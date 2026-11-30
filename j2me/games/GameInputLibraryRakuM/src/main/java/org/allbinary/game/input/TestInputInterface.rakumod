# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_TestInputInterface;

role org::allbinary::game::input::TestInputInterface does org::allbinary::graphics::paint::PaintableInterface {
}

class org::allbinary::game::input::TestInputInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TestInputInterface;
        $jci_TestInputInterface = True;
    }
    
    
    
    
    
    
}


JR.register('org::allbinary::game::input::TestInputInterface', org::allbinary::game::input::TestInputInterface);
JR.register('org::allbinary::game::input::TestInputInterface_jstatics', org::allbinary::game::input::TestInputInterface_jstatics);
#jdeclare: up_0 down_0 left_0 right_0 strafeLeft_0 strafeRight_0

