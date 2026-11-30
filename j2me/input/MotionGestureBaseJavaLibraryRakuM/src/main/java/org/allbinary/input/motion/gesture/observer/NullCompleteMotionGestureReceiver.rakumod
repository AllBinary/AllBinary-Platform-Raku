# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::gesture::observer::CompleteMotionGestureListenerInterface;
my $jci_NullCompleteMotionGestureReceiver;

class org::allbinary::input::motion::gesture::observer::NullCompleteMotionGestureReceiver is java::lang::Object does org::allbinary::input::motion::gesture::observer::CompleteMotionGestureListenerInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NullCompleteMotionGestureReceiver or org::allbinary::input::motion::gesture::observer::NullCompleteMotionGestureReceiver.jclinit; }

    method jclinit() {
        return if $jci_NullCompleteMotionGestureReceiver;
        $jci_NullCompleteMotionGestureReceiver = True;
    }

    method initFields_NullCompleteMotionGestureReceiver() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NullCompleteMotionGestureReceiver_0() {
        self.jinit_Object_0();
        self.initFields_NullCompleteMotionGestureReceiver();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3('Null Gesture Reciever', self, $commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method onMotionGestureCompleted_1($list is copy) {
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::NullCompleteMotionGestureReceiver', org::allbinary::input::motion::gesture::observer::NullCompleteMotionGestureReceiver);

