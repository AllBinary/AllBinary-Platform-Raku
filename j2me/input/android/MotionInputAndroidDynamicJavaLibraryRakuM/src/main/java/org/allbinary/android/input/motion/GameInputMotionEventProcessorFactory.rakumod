# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputMotionEventProcessorFactory;

class org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory is java::lang::Object {

    submethod TWEAK() { $jci_GameInputMotionEventProcessorFactory or org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionEventProcessorFactory;
        $jci_GameInputMotionEventProcessorFactory = True;
    }

    method initFields_GameInputMotionEventProcessorFactory() {
        self;
    }

    method jinit_GameInputMotionEventProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameInputMotionEventProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameInputMotionEventProcessorFactory or org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory.jclinit;
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION <= 4)) {
            return JR.c('org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1').getInstance_0();
        } else {
            return JR.c('org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5').getInstance_0();
        }
    }
}


JR.register('org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory', org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory);

