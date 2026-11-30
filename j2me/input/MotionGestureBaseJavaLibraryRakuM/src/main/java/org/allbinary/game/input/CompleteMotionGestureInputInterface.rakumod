# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
my $jci_CompleteMotionGestureInputInterface;

role org::allbinary::game::input::CompleteMotionGestureInputInterface does org::allbinary::layer::NamedInterface {
}

class org::allbinary::game::input::CompleteMotionGestureInputInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CompleteMotionGestureInputInterface;
        $jci_CompleteMotionGestureInputInterface = True;
    }
}


JR.register('org::allbinary::game::input::CompleteMotionGestureInputInterface', org::allbinary::game::input::CompleteMotionGestureInputInterface);
JR.register('org::allbinary::game::input::CompleteMotionGestureInputInterface_jstatics', org::allbinary::game::input::CompleteMotionGestureInputInterface_jstatics);

