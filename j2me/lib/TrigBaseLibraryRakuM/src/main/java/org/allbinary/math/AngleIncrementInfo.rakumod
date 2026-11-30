# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_AngleIncrementInfo;
my $jsf_AngleIncrementInfo__INCREMENT = 'Inc: ';

class org::allbinary::math::AngleIncrementInfo is java::lang::Object {
    has $.jf_angleIncrement is rw = 0;
    has $.jf_DOWN_FRAME is rw = Any;
    has $.jf_UP_FRAME is rw = Any;
    has $.jf_LEFT_FRAME is rw = Any;
    has $.jf_RIGHT_FRAME is rw = Any;
    has $.jf_frameUtil is rw = Any;

    submethod TWEAK() { $jci_AngleIncrementInfo or org::allbinary::math::AngleIncrementInfo.jclinit; }

    method jclinit() {
        return if $jci_AngleIncrementInfo;
        $jci_AngleIncrementInfo = True;
    }
    method jsget_INCREMENT() is rw { $jci_AngleIncrementInfo or org::allbinary::math::AngleIncrementInfo.jclinit; $jsf_AngleIncrementInfo__INCREMENT }

    method initFields_AngleIncrementInfo() {
        $!jf_frameUtil = JR.c('org::allbinary::math::FrameUtil').getInstance_0();
        self;
    }
    method jinit_AngleIncrementInfo_1($angleIncrement is copy) {
        self.jinit_Object_0();
        self.initFields_AngleIncrementInfo();
        $!jf_angleIncrement = $angleIncrement;
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        $!jf_DOWN_FRAME = $smallIntegerSingletonFactory.getAt_1(JR.idiv($angleFactory.jf_DOWN.getValue_0(), $!jf_angleIncrement));
        $!jf_UP_FRAME = $smallIntegerSingletonFactory.getAt_1($angleFactory.jf_UP.getValue_0());
        $!jf_LEFT_FRAME = $smallIntegerSingletonFactory.getAt_1(JR.idiv($angleFactory.jf_LEFT.getValue_0(), $!jf_angleIncrement));
        $!jf_RIGHT_FRAME = $smallIntegerSingletonFactory.getAt_1(JR.idiv($angleFactory.jf_RIGHT.getValue_0(), $!jf_angleIncrement));
        self;
    }
    method getFrameAngle_1($frame is copy) {
        return $!jf_frameUtil.getFrameAngle_2($frame, $!jf_angleIncrement);
    }
    method getAngleIncrement_0() {
        return $!jf_angleIncrement;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($jsf_AngleIncrementInfo__INCREMENT).appendshort_1($!jf_angleIncrement).toString_0();
    }
    method getClosestGeneralDirection_1($angle is copy) {
        my $closestDirection = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(360);
        if ((JR.i32($!jf_UP_FRAME.intValue_0() - $angle) < JR.i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $!jf_UP_FRAME;
        }
        if ((JR.i32($!jf_DOWN_FRAME.intValue_0() - $angle) < JR.i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $!jf_DOWN_FRAME;
        }
        if ((JR.i32($!jf_LEFT_FRAME.intValue_0() - $angle) < JR.i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $!jf_LEFT_FRAME;
        }
        if ((JR.i32($!jf_RIGHT_FRAME.intValue_0() - $angle) < JR.i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $!jf_RIGHT_FRAME;
        }
        return $closestDirection.intValue_0();
    }
}


JR.register('org::allbinary::math::AngleIncrementInfo', org::allbinary::math::AngleIncrementInfo);

