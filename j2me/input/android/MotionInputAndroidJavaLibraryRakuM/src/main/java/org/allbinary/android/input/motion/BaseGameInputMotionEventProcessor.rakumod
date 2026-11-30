# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::MotionEventProcessor;
my $jci_BaseGameInputMotionEventProcessor;

class org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor is org::allbinary::android::input::motion::MotionEventProcessor {
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameMotionGestureListener is rw = Any;

    submethod TWEAK() { $jci_BaseGameInputMotionEventProcessor or org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor.jclinit; }

    method jclinit() {
        return if $jci_BaseGameInputMotionEventProcessor;
        $jci_BaseGameInputMotionEventProcessor = True;
        org::allbinary::android::input::motion::MotionEventProcessor.jclinit;
    }

    method initFields_BaseGameInputMotionEventProcessor() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_BaseGameInputMotionEventProcessor_0() {
        self.jinit_MotionEventProcessor_0();
        self.initFields_BaseGameInputMotionEventProcessor();
        $!jf_gameMotionGestureListener = JR.c('org::allbinary::input::motion::gesture::observer::GameMotionGestureListener').new.jinit_GameMotionGestureListener_1(JR.c('org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory').getInstance_0());
        self.addListener_0();
        self;
    }
    method process_1($motionEvent is copy) {
    }
    method addListener_0() {
        my $motionGesturesHandler = JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0();
        $motionGesturesHandler.addListenerInterface_1($!jf_gameMotionGestureListener);
    }
}


JR.register('org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor', org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor);

