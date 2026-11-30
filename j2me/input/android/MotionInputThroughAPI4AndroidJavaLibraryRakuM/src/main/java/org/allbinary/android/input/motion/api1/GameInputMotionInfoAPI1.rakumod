# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api1
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::GameInputMotionInfo;
my $jci_GameInputMotionInfoAPI1;
my $jsf_GameInputMotionInfoAPI1__instance = Any;

class org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1 is org::allbinary::android::input::motion::GameInputMotionInfo {

    submethod TWEAK() { $jci_GameInputMotionInfoAPI1 or org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionInfoAPI1;
        $jci_GameInputMotionInfoAPI1 = True;
        org::allbinary::android::input::motion::GameInputMotionInfo.jclinit;
        $jsf_GameInputMotionInfoAPI1__instance = JR.c('org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1').new.jinit_GameInputMotionInfoAPI1_0();
    }
    method jsget_instance() is rw { $jci_GameInputMotionInfoAPI1 or org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1.jclinit; $jsf_GameInputMotionInfoAPI1__instance }

    method initFields_GameInputMotionInfoAPI1() {
        self;
    }
    method getInstance_0() {
        $jci_GameInputMotionInfoAPI1 or org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1.jclinit;
        return $jsf_GameInputMotionInfoAPI1__instance;
    }
    method jinit_GameInputMotionInfoAPI1_0() {
        self.jinit_GameInputMotionInfo_2(4, 1);
        self.initFields_GameInputMotionInfoAPI1();
        self;
    }
}


JR.register('org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1', org::allbinary::android::input::motion::api1::GameInputMotionInfoAPI1);

