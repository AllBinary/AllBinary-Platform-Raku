# Generated Code Do Not Modify
# package org.allbinary.android.api30
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::api5::ActivityFractureUtilAPI5;
my $jci_ActivityFractureUtilAPI30;
my $jsf_ActivityFractureUtilAPI30__instance30 = Any;

class org::allbinary::android::api30::ActivityFractureUtilAPI30 is org::allbinary::android::api5::ActivityFractureUtilAPI5 {

    submethod TWEAK() { $jci_ActivityFractureUtilAPI30 or org::allbinary::android::api30::ActivityFractureUtilAPI30.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureUtilAPI30;
        $jci_ActivityFractureUtilAPI30 = True;
        org::allbinary::android::api5::ActivityFractureUtilAPI5.jclinit;
        $jsf_ActivityFractureUtilAPI30__instance30 = JR.c('org::allbinary::android::api30::ActivityFractureUtilAPI30').new.jinit_ActivityFractureUtilAPI30_0();
    }
    method jsget_instance30() is rw { $jci_ActivityFractureUtilAPI30 or org::allbinary::android::api30::ActivityFractureUtilAPI30.jclinit; $jsf_ActivityFractureUtilAPI30__instance30 }

    method initFields_ActivityFractureUtilAPI30() {
        self;
    }

    method jinit_ActivityFractureUtilAPI30_0() {
        self.jinit_ActivityFractureUtilAPI5_0();
        self.initFields_ActivityFractureUtilAPI30();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureUtilAPI30 or org::allbinary::android::api30::ActivityFractureUtilAPI30.jclinit;
        return $jsf_ActivityFractureUtilAPI30__instance30;
    }
    method setFullScreen_1($activity is copy) {
        my $window = $activity.getWindow_0();
        my $windowInsetsController = JR.c('androidx::core::view::WindowCompat').getInsetsController_2($window, $window.getDecorView_0());
        $windowInsetsController.hide_1(JR.c('androidx::core::view::WindowInsetsCompat').jsget_Type.systemBars_0());
        $windowInsetsController.setSystemBarsBehavior_1(JR.c('androidx::core::view::WindowInsetsControllerCompat').jsget_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
    }
}


JR.register('org::allbinary::android::api30::ActivityFractureUtilAPI30', org::allbinary::android::api30::ActivityFractureUtilAPI30);

