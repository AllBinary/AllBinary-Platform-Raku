# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_CompleteMotionGestureInputEventListenerInterface;

role org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CompleteMotionGestureInputEventListenerInterface;
        $jci_CompleteMotionGestureInputEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface', org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface);
JR.register('org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface_jstatics', org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface_jstatics);
#jdeclare: onCompleteMotionGestureInputEvent_1

