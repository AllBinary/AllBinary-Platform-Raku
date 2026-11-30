# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_FrameUtil;
my $jsf_FrameUtil__instance = Any;

class org::allbinary::math::FrameUtil is java::lang::Object {

    submethod TWEAK() { $jci_FrameUtil or org::allbinary::math::FrameUtil.jclinit; }

    method jclinit() {
        return if $jci_FrameUtil;
        $jci_FrameUtil = True;
        $jsf_FrameUtil__instance = JR.c('org::allbinary::math::FrameUtil').new.jinit_FrameUtil_0();
    }
    method jsget_instance() is rw { $jci_FrameUtil or org::allbinary::math::FrameUtil.jclinit; $jsf_FrameUtil__instance }

    method initFields_FrameUtil() {
        self;
    }
    method getInstance_0() {
        $jci_FrameUtil or org::allbinary::math::FrameUtil.jclinit;
        return $jsf_FrameUtil__instance;
    }
    method jinit_FrameUtil_0() {
        self.jinit_Object_0();
        self.initFields_FrameUtil();
        self;
    }
    method getFrameForAngle_2($angle is copy, $angleIncrement is copy) {
        return JR.idiv(self.adjustAngleToFrameAngle_1($angle), $angleIncrement);
    }
    method getFrameAngle_2($frame is copy, $angleIncrement is copy) {
        my $frameAngle = JR.i32(JR.i32($angleIncrement * $frame) - 90);
        return self.adjustAngleToFrameAngle_1($frameAngle);
    }
    method adjustAngleToFrameAngle_1($currentAngle is copy) {
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        if (($currentAngle > 359)) {
            $currentAngle = (JR.i32($currentAngle - $angleFactory.jf_TOTAL_ANGLE));
            while (($currentAngle > 359)) {
                $currentAngle = (JR.i32($currentAngle - $angleFactory.jf_TOTAL_ANGLE));
            }
        }
        if (($currentAngle < 0)) {
            $currentAngle = (JR.i32($currentAngle + $angleFactory.jf_TOTAL_ANGLE));
            while (($currentAngle < 0)) {
                $currentAngle = (JR.i32($currentAngle + $angleFactory.jf_TOTAL_ANGLE));
            }
        }
        return $currentAngle;
    }
}


JR.register('org::allbinary::math::FrameUtil', org::allbinary::math::FrameUtil);

