# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_ActivityFractureUtil;

class org::allbinary::android::ActivityFractureUtil is java::lang::Object {

    submethod TWEAK() { $jci_ActivityFractureUtil or org::allbinary::android::ActivityFractureUtil.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureUtil;
        $jci_ActivityFractureUtil = True;
    }

    method initFields_ActivityFractureUtil() {
        self;
    }

    method jinit_ActivityFractureUtil_0() {
        self.jinit_Object_0();
        self.initFields_ActivityFractureUtil();
        self;
    }
    method process_1($activity is copy) {
    }
    method setFullScreen_1($activity is copy) {
    }
}


JR.register('org::allbinary::android::ActivityFractureUtil', org::allbinary::android::ActivityFractureUtil);

