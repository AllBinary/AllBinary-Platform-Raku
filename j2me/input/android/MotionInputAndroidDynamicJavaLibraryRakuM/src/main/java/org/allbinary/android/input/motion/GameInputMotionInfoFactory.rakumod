# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputMotionInfoFactory;

class org::allbinary::android::input::motion::GameInputMotionInfoFactory is java::lang::Object {

    submethod TWEAK() { $jci_GameInputMotionInfoFactory or org::allbinary::android::input::motion::GameInputMotionInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionInfoFactory;
        $jci_GameInputMotionInfoFactory = True;
    }

    method initFields_GameInputMotionInfoFactory() {
        self;
    }

    method jinit_GameInputMotionInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameInputMotionInfoFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameInputMotionInfoFactory or org::allbinary::android::input::motion::GameInputMotionInfoFactory.jclinit;
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION <= 4)) {
            return JR.c('org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1').getInstance_0();
        } else {
            return JR.c('org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5').getInstance_0();
        }
    }
}


JR.register('org::allbinary::android::input::motion::GameInputMotionInfoFactory', org::allbinary::android::input::motion::GameInputMotionInfoFactory);

