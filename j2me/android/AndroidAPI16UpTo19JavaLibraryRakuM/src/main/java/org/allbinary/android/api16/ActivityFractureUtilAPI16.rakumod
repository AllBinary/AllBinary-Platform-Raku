# Generated Code Do Not Modify
# package org.allbinary.android.api16
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::api5::ActivityFractureUtilAPI5;
my $jci_ActivityFractureUtilAPI16;
my $jsf_ActivityFractureUtilAPI16__instance16 = Any;

class org::allbinary::android::api16::ActivityFractureUtilAPI16 is org::allbinary::android::api5::ActivityFractureUtilAPI5 {

    submethod TWEAK() { $jci_ActivityFractureUtilAPI16 or org::allbinary::android::api16::ActivityFractureUtilAPI16.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureUtilAPI16;
        $jci_ActivityFractureUtilAPI16 = True;
        org::allbinary::android::api5::ActivityFractureUtilAPI5.jclinit;
        $jsf_ActivityFractureUtilAPI16__instance16 = JR.c('org::allbinary::android::api16::ActivityFractureUtilAPI16').new.jinit_ActivityFractureUtilAPI16_0();
    }
    method jsget_instance16() is rw { $jci_ActivityFractureUtilAPI16 or org::allbinary::android::api16::ActivityFractureUtilAPI16.jclinit; $jsf_ActivityFractureUtilAPI16__instance16 }

    method initFields_ActivityFractureUtilAPI16() {
        self;
    }

    method jinit_ActivityFractureUtilAPI16_0() {
        self.jinit_ActivityFractureUtilAPI5_0();
        self.initFields_ActivityFractureUtilAPI16();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureUtilAPI16 or org::allbinary::android::api16::ActivityFractureUtilAPI16.jclinit;
        return $jsf_ActivityFractureUtilAPI16__instance16;
    }
    method setFullScreen_1($activity is copy) {
        my $decorView = $activity.getWindow_0().getDecorView_0();
        my $visibility = JR.bitop('BINARY_OR', JR.c('android::view::View').jsget_SYSTEM_UI_FLAG_HIDE_NAVIGATION, JR.c('android::view::View').jsget_SYSTEM_UI_FLAG_FULLSCREEN);
        $decorView.setSystemUiVisibility_1($visibility);
    }
}


JR.register('org::allbinary::android::api16::ActivityFractureUtilAPI16', org::allbinary::android::api16::ActivityFractureUtilAPI16);

