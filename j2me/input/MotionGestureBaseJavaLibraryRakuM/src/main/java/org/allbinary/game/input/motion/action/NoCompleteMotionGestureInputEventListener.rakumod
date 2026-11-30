# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::CompleteMotionGestureInputEventListener;
my $jci_NoCompleteMotionGestureInputEventListener;
my $jsf_NoCompleteMotionGestureInputEventListener__instance = Any;

class org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener is org::allbinary::game::input::CompleteMotionGestureInputEventListener {

    submethod TWEAK() { $jci_NoCompleteMotionGestureInputEventListener or org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener.jclinit; }

    method jclinit() {
        return if $jci_NoCompleteMotionGestureInputEventListener;
        $jci_NoCompleteMotionGestureInputEventListener = True;
        org::allbinary::game::input::CompleteMotionGestureInputEventListener.jclinit;
        $jsf_NoCompleteMotionGestureInputEventListener__instance = JR.c('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener').new.jinit_NoCompleteMotionGestureInputEventListener_0();
    }
    method jsget_instance() is rw { $jci_NoCompleteMotionGestureInputEventListener or org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener.jclinit; $jsf_NoCompleteMotionGestureInputEventListener__instance }

    method initFields_NoCompleteMotionGestureInputEventListener() {
        self;
    }
    method jinit_NoCompleteMotionGestureInputEventListener_0() {
        self.jinit_CompleteMotionGestureInputEventListener_0();
        self.initFields_NoCompleteMotionGestureInputEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent is copy) {
    }
    method getInstance_0() {
        $jci_NoCompleteMotionGestureInputEventListener or org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener.jclinit;
        return $jsf_NoCompleteMotionGestureInputEventListener__instance;
    }
}


JR.register('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener', org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener);

