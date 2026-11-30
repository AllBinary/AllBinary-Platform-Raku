# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionEventProcessor;

class org::allbinary::android::input::motion::MotionEventProcessor is java::lang::Object {

    submethod TWEAK() { $jci_MotionEventProcessor or org::allbinary::android::input::motion::MotionEventProcessor.jclinit; }

    method jclinit() {
        return if $jci_MotionEventProcessor;
        $jci_MotionEventProcessor = True;
    }

    method initFields_MotionEventProcessor() {
        self;
    }
    method jinit_MotionEventProcessor_0() {
        self.jinit_Object_0();
        self.initFields_MotionEventProcessor();
        self;
    }
    method process_1($motionEvent is copy) {
    }
}


JR.register('org::allbinary::android::input::motion::MotionEventProcessor', org::allbinary::android::input::motion::MotionEventProcessor);

