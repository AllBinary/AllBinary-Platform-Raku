# Generated Code Do Not Modify
# package org.allbinary.android.api1
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::ActivityFractureUtil;
my $jci_ActivityFractureUtilAPI1;
my $jsf_ActivityFractureUtilAPI1__instance = Any;

class org::allbinary::android::api1::ActivityFractureUtilAPI1 is org::allbinary::android::ActivityFractureUtil {

    submethod TWEAK() { $jci_ActivityFractureUtilAPI1 or org::allbinary::android::api1::ActivityFractureUtilAPI1.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureUtilAPI1;
        $jci_ActivityFractureUtilAPI1 = True;
        org::allbinary::android::ActivityFractureUtil.jclinit;
        $jsf_ActivityFractureUtilAPI1__instance = JR.c('org::allbinary::android::api1::ActivityFractureUtilAPI1').new.jinit_ActivityFractureUtilAPI1_0();
    }
    method jsget_instance() is rw { $jci_ActivityFractureUtilAPI1 or org::allbinary::android::api1::ActivityFractureUtilAPI1.jclinit; $jsf_ActivityFractureUtilAPI1__instance }

    method initFields_ActivityFractureUtilAPI1() {
        self;
    }

    method jinit_ActivityFractureUtilAPI1_0() {
        self.jinit_ActivityFractureUtil_0();
        self.initFields_ActivityFractureUtilAPI1();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureUtilAPI1 or org::allbinary::android::api1::ActivityFractureUtilAPI1.jclinit;
        return $jsf_ActivityFractureUtilAPI1__instance;
    }
    method process_1($activity is copy) {
    }
    method setFullScreen_1($activity is copy) {
        $activity.getWindow_0().setFlags_2(JR.c('android::view::WindowManager').jsget_LayoutParams.jf_FLAG_FULLSCREEN, JR.c('android::view::WindowManager').jsget_LayoutParams.jf_FLAG_FULLSCREEN);
    }
}


JR.register('org::allbinary::android::api1::ActivityFractureUtilAPI1', org::allbinary::android::api1::ActivityFractureUtilAPI1);

