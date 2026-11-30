# Generated Code Do Not Modify
# package org.allbinary.android.api19
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::api5::ActivityFractureUtilAPI5;
my $jci_ActivityFractureUtilAPI19;
my $jsf_ActivityFractureUtilAPI19__instance19 = Any;

class org::allbinary::android::api19::ActivityFractureUtilAPI19 is org::allbinary::android::api5::ActivityFractureUtilAPI5 {

    submethod TWEAK() { $jci_ActivityFractureUtilAPI19 or org::allbinary::android::api19::ActivityFractureUtilAPI19.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureUtilAPI19;
        $jci_ActivityFractureUtilAPI19 = True;
        org::allbinary::android::api5::ActivityFractureUtilAPI5.jclinit;
        $jsf_ActivityFractureUtilAPI19__instance19 = JR.c('org::allbinary::android::api19::ActivityFractureUtilAPI19').new.jinit_ActivityFractureUtilAPI19_0();
    }
    method jsget_instance19() is rw { $jci_ActivityFractureUtilAPI19 or org::allbinary::android::api19::ActivityFractureUtilAPI19.jclinit; $jsf_ActivityFractureUtilAPI19__instance19 }

    method initFields_ActivityFractureUtilAPI19() {
        self;
    }

    method jinit_ActivityFractureUtilAPI19_0() {
        self.jinit_ActivityFractureUtilAPI5_0();
        self.initFields_ActivityFractureUtilAPI19();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureUtilAPI19 or org::allbinary::android::api19::ActivityFractureUtilAPI19.jclinit;
        return $jsf_ActivityFractureUtilAPI19__instance19;
    }
    method setFullScreen_1($activity is copy) {
        my $decorView = $activity.getWindow_0().getDecorView_0();
        my $visibility = JR.bitop('BINARY_OR', JR.bitop('BINARY_OR', JR.c('android::view::View').jsget_SYSTEM_UI_FLAG_IMMERSIVE_STICKY, JR.c('android::view::View').jsget_SYSTEM_UI_FLAG_HIDE_NAVIGATION), JR.c('android::view::View').jsget_SYSTEM_UI_FLAG_FULLSCREEN);
        $decorView.setSystemUiVisibility_1($visibility);
    }
}


JR.register('org::allbinary::android::api19::ActivityFractureUtilAPI19', org::allbinary::android::api19::ActivityFractureUtilAPI19);

