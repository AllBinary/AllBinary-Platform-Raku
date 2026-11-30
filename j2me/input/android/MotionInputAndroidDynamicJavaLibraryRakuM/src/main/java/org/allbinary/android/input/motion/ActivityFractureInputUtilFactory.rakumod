# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_ActivityFractureInputUtilFactory;

class org::allbinary::android::input::motion::ActivityFractureInputUtilFactory is java::lang::Object {

    submethod TWEAK() { $jci_ActivityFractureInputUtilFactory or org::allbinary::android::input::motion::ActivityFractureInputUtilFactory.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureInputUtilFactory;
        $jci_ActivityFractureInputUtilFactory = True;
    }

    method initFields_ActivityFractureInputUtilFactory() {
        self;
    }

    method jinit_ActivityFractureInputUtilFactory_0() {
        self.jinit_Object_0();
        self.initFields_ActivityFractureInputUtilFactory();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureInputUtilFactory or org::allbinary::android::input::motion::ActivityFractureInputUtilFactory.jclinit;
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION <= 4)) {
            return JR.c('org::allbinary::android::api1::ActivityFractureUtilAPI1').getInstance_0();
        } elsif (($SDK_VERSION <= 15)) {
            return JR.c('org::allbinary::android::api5::ActivityFractureUtilAPI5').getInstance_0();
        } elsif (($SDK_VERSION <= 16)) {
            return JR.c('org::allbinary::android::api16::ActivityFractureUtilAPI16').getInstance_0();
        } else {
            return JR.c('org::allbinary::android::api19::ActivityFractureUtilAPI19').getInstance_0();
        }
    }
}


JR.register('org::allbinary::android::input::motion::ActivityFractureInputUtilFactory', org::allbinary::android::input::motion::ActivityFractureInputUtilFactory);

