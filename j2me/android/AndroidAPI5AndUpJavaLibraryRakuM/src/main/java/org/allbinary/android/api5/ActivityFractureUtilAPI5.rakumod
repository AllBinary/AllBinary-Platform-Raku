# Generated Code Do Not Modify
# package org.allbinary.android.api5
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::api1::ActivityFractureUtilAPI1;
my $jci_ActivityFractureUtilAPI5;
my $jsf_ActivityFractureUtilAPI5__instance5 = Any;

class org::allbinary::android::api5::ActivityFractureUtilAPI5 is org::allbinary::android::api1::ActivityFractureUtilAPI1 {
    has $.jf_FEATURE_TOUCHSCREEN_MULTITOUCH is rw = Any;
    has $.jf_FEATURE_TOUCHSCREEN is rw = Any;
    has $.jf_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT is rw = Any;

    submethod TWEAK() { $jci_ActivityFractureUtilAPI5 or org::allbinary::android::api5::ActivityFractureUtilAPI5.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureUtilAPI5;
        $jci_ActivityFractureUtilAPI5 = True;
        org::allbinary::android::api1::ActivityFractureUtilAPI1.jclinit;
        $jsf_ActivityFractureUtilAPI5__instance5 = JR.c('org::allbinary::android::api5::ActivityFractureUtilAPI5').new.jinit_ActivityFractureUtilAPI5_0();
    }
    method jsget_instance5() is rw { $jci_ActivityFractureUtilAPI5 or org::allbinary::android::api5::ActivityFractureUtilAPI5.jclinit; $jsf_ActivityFractureUtilAPI5__instance5 }

    method initFields_ActivityFractureUtilAPI5() {
        $!jf_FEATURE_TOUCHSCREEN_MULTITOUCH = 'android.hardware.touchscreen.multitouch';
        $!jf_FEATURE_TOUCHSCREEN = 'android.hardware.touchscreen';
        $!jf_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = 'android.hardware.touchscreen.multitouch.distinct';
        self;
    }

    method jinit_ActivityFractureUtilAPI5_0() {
        self.jinit_ActivityFractureUtilAPI1_0();
        self.initFields_ActivityFractureUtilAPI5();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureUtilAPI5 or org::allbinary::android::api5::ActivityFractureUtilAPI5.jclinit;
        return $jsf_ActivityFractureUtilAPI5__instance5;
    }
    method process_1($activity is copy) {
        my $touchScreenFactory = JR.c('org::allbinary::input::motion::button::TouchScreenFactory').getInstance_0();
        my $touchScreenTypeFactory = JR.c('org::allbinary::input::motion::button::TouchScreenTypeFactory').getInstance_0();
        $touchScreenFactory.setTouch_1(self.isTouch_1($activity));
        $touchScreenFactory.setMultiTouch_1(self.isMultiTouch_1($activity));
        $touchScreenFactory.setMultiTouchDistinct_1(self.isMultiTouchDistinct_1($activity));
        $touchScreenTypeFactory.update_1($activity);
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($touchScreenFactory.toString_0(), self, $commonStrings.jf_PROCESS);
    }
    method isTouch_1($activity is copy) {
        return self.isFeature_2($activity, $!jf_FEATURE_TOUCHSCREEN);
    }
    method isMultiTouch_1($activity is copy) {
        return self.isFeature_2($activity, $!jf_FEATURE_TOUCHSCREEN_MULTITOUCH);
    }
    method isMultiTouchDistinct_1($activity is copy) {
        return self.isFeature_2($activity, $!jf_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT);
    }
    method isFeature_2($activity is copy, $property is copy) {
        return $activity.getPackageManager_0().hasSystemFeature_1($property);
    }
}


JR.register('org::allbinary::android::api5::ActivityFractureUtilAPI5', org::allbinary::android::api5::ActivityFractureUtilAPI5);

