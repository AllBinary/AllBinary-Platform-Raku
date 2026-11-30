# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_AngleInfo;
my $jsf_AngleInfo__ANGLE = 'Angle: ';

class org::allbinary::math::AngleInfo is java::lang::Object {
    has $.jf_angleIncrementInfo is rw = Any;
    has $.jf_angle is rw = 0;
    has $.jf_frameUtil is rw = Any;

    submethod TWEAK() { $jci_AngleInfo or org::allbinary::math::AngleInfo.jclinit; }

    method jclinit() {
        return if $jci_AngleInfo;
        $jci_AngleInfo = True;
    }
    method jsget_ANGLE() is rw { $jci_AngleInfo or org::allbinary::math::AngleInfo.jclinit; $jsf_AngleInfo__ANGLE }

    method initFields_AngleInfo() {
        $!jf_angle = 0;
        $!jf_frameUtil = JR.c('org::allbinary::math::FrameUtil').getInstance_0();
        self;
    }
    method getInstance_1($angleIncrement is copy) {
        $jci_AngleInfo or org::allbinary::math::AngleInfo.jclinit;
        return JR.c('org::allbinary::math::AngleInfo').new.jinit_AngleInfo_1(JR.c('org::allbinary::math::AngleIncrementInfoFactory').getInstance_0().getAt_1($angleIncrement));
    }
    method jinit_AngleInfo_1($angleIncrementInfo is copy) {
        self.jinit_Object_0();
        self.initFields_AngleInfo();
        $!jf_angleIncrementInfo = $angleIncrementInfo;
        self;
    }
    method adjustAngle_1($frame is copy) {
        my $newAngle = JR.i32(JR.i32($!jf_angleIncrementInfo.getAngleIncrement_0() * $frame) - 90);
        self.setAngle_1(JR.i16($!jf_frameUtil.adjustAngleToFrameAngle_1($newAngle)));
    }
    method getAngle_0() {
        return $!jf_angle;
    }
    method setAngle_1($angle is copy) {
        $!jf_angle = $angle;
    }
    method getAngleIncrementInfo_0() {
        return $!jf_angleIncrementInfo;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($jsf_AngleInfo__ANGLE);
        $stringBuffer.appendshort_1($!jf_angle);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getAngleIncrementInfo_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::math::AngleInfo', org::allbinary::math::AngleInfo);

