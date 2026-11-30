# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface;
my $jci_CompleteMotionGestureInputEventListener;

class org::allbinary::game::input::CompleteMotionGestureInputEventListener is java::lang::Object does org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface {

    submethod TWEAK() { $jci_CompleteMotionGestureInputEventListener or org::allbinary::game::input::CompleteMotionGestureInputEventListener.jclinit; }

    method jclinit() {
        return if $jci_CompleteMotionGestureInputEventListener;
        $jci_CompleteMotionGestureInputEventListener = True;
    }

    method initFields_CompleteMotionGestureInputEventListener() {
        self;
    }

    method jinit_CompleteMotionGestureInputEventListener_0() {
        self.jinit_Object_0();
        self.initFields_CompleteMotionGestureInputEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
    }
    method onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent is copy) {
    }
}


JR.register('org::allbinary::game::input::CompleteMotionGestureInputEventListener', org::allbinary::game::input::CompleteMotionGestureInputEventListener);

