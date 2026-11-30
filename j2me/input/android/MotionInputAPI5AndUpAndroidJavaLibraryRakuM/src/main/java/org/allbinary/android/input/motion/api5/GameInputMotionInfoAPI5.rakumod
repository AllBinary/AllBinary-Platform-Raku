# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api5
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::GameInputMotionInfo;
my $jci_GameInputMotionInfoAPI5;
my $jsf_GameInputMotionInfoAPI5__instance = Any;

class org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5 is org::allbinary::android::input::motion::GameInputMotionInfo {

    submethod TWEAK() { $jci_GameInputMotionInfoAPI5 or org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionInfoAPI5;
        $jci_GameInputMotionInfoAPI5 = True;
        org::allbinary::android::input::motion::GameInputMotionInfo.jclinit;
        $jsf_GameInputMotionInfoAPI5__instance = JR.c('org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5').new.jinit_GameInputMotionInfoAPI5_0();
    }
    method jsget_instance() is rw { $jci_GameInputMotionInfoAPI5 or org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5.jclinit; $jsf_GameInputMotionInfoAPI5__instance }

    method initFields_GameInputMotionInfoAPI5() {
        self;
    }
    method getInstance_0() {
        $jci_GameInputMotionInfoAPI5 or org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5.jclinit;
        return $jsf_GameInputMotionInfoAPI5__instance;
    }
    method jinit_GameInputMotionInfoAPI5_0() {
        self.jinit_GameInputMotionInfo_2(JR.c('java::lang::Integer').jsget_MAX_VALUE, 10);
        self.initFields_GameInputMotionInfoAPI5();
        self;
    }
}


JR.register('org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5', org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5);

