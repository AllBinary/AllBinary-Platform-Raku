# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::MotionEventProcessor;
my $jci_NoMotionEventProcessor;
my $jsf_NoMotionEventProcessor__SINGLETON = Any;

class org::allbinary::android::input::motion::NoMotionEventProcessor is org::allbinary::android::input::motion::MotionEventProcessor {

    submethod TWEAK() { $jci_NoMotionEventProcessor or org::allbinary::android::input::motion::NoMotionEventProcessor.jclinit; }

    method jclinit() {
        return if $jci_NoMotionEventProcessor;
        $jci_NoMotionEventProcessor = True;
        org::allbinary::android::input::motion::MotionEventProcessor.jclinit;
        $jsf_NoMotionEventProcessor__SINGLETON = JR.c('org::allbinary::android::input::motion::MotionEventProcessor').new.jinit_MotionEventProcessor_0();
    }
    method jsget_SINGLETON() is rw { $jci_NoMotionEventProcessor or org::allbinary::android::input::motion::NoMotionEventProcessor.jclinit; $jsf_NoMotionEventProcessor__SINGLETON }

    method initFields_NoMotionEventProcessor() {
        self;
    }

    method jinit_NoMotionEventProcessor_0() {
        self.jinit_MotionEventProcessor_0();
        self.initFields_NoMotionEventProcessor();
        self;
    }
    method getInstance_0() {
        $jci_NoMotionEventProcessor or org::allbinary::android::input::motion::NoMotionEventProcessor.jclinit;
        return $jsf_NoMotionEventProcessor__SINGLETON;
    }
}


JR.register('org::allbinary::android::input::motion::NoMotionEventProcessor', org::allbinary::android::input::motion::NoMotionEventProcessor);

