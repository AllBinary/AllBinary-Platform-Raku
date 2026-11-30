# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_AngleFactory;
my $jsf_AngleFactory__instance = Any;

class org::allbinary::math::AngleFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_TOTAL_ANGLE is rw = 0;
    has $.jf_QUARTER_TOTAL_ANGLE is rw = 0;
    has $.jf_angleArray is rw = Any;
    has $.jf_NEGATIVE_ONE is rw = 0;
    has $.jf_NOT_ANGLE is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_frameUtil is rw = Any;

    submethod TWEAK() { $jci_AngleFactory or org::allbinary::math::AngleFactory.jclinit; }

    method jclinit() {
        return if $jci_AngleFactory;
        $jci_AngleFactory = True;
        $jsf_AngleFactory__instance = JR.c('org::allbinary::math::AngleFactory').new.jinit_AngleFactory_0();
    }
    method jsget_instance() is rw { $jci_AngleFactory or org::allbinary::math::AngleFactory.jclinit; $jsf_AngleFactory__instance }

    method initFields_AngleFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_TOTAL_ANGLE = 360;
        $!jf_QUARTER_TOTAL_ANGLE = 90;
        $!jf_angleArray = JR.newArray($!jf_TOTAL_ANGLE, Any);
        $!jf_NEGATIVE_ONE = JR.i16(JR.i32(-1));
        $!jf_NOT_ANGLE = JR.c('org::allbinary::math::NamedAngle').new.jinit_NamedAngle_2($!jf_NEGATIVE_ONE, JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY);
        $!jf_frameUtil = JR.c('org::allbinary::math::FrameUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AngleFactory or org::allbinary::math::AngleFactory.jclinit;
        return $jsf_AngleFactory__instance;
    }
    method jinit_AngleFactory_0() {
        self.jinit_Object_0();
        self.initFields_AngleFactory();
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        my $total = JR.i16($!jf_angleArray.elems);
        $!jf_UP = JR.c('org::allbinary::math::NamedAngle').new.jinit_NamedAngle_2(JR.i16(0), $commonPhoneStrings.jf_UP);
        $!jf_angleArray[0] = $!jf_UP;
        {
            my $index = 1;
            loop (; ($index < 90); JR.inc('INT', $index, 1)) {
            $!jf_angleArray[$index] = JR.c('org::allbinary::math::Angle').new.jinit_Angle_1(JR.i16($index));
        }
        }
        $!jf_RIGHT = JR.c('org::allbinary::math::NamedAngle').new.jinit_NamedAngle_2(JR.i16(90), $commonPhoneStrings.jf_RIGHT);
        $!jf_angleArray[90] = $!jf_RIGHT;
        {
            my $index = 91;
            loop (; ($index < 180); JR.inc('INT', $index, 1)) {
            $!jf_angleArray[$index] = JR.c('org::allbinary::math::Angle').new.jinit_Angle_1(JR.i16($index));
        }
        }
        $!jf_DOWN = JR.c('org::allbinary::math::NamedAngle').new.jinit_NamedAngle_2(JR.i16(180), $commonPhoneStrings.jf_DOWN);
        $!jf_angleArray[180] = $!jf_DOWN;
        {
            my $index = 181;
            loop (; ($index < 270); JR.inc('INT', $index, 1)) {
            $!jf_angleArray[$index] = JR.c('org::allbinary::math::Angle').new.jinit_Angle_1(JR.i16($index));
        }
        }
        $!jf_LEFT = JR.c('org::allbinary::math::NamedAngle').new.jinit_NamedAngle_2(JR.i16(270), $commonPhoneStrings.jf_LEFT);
        $!jf_angleArray[270] = $!jf_LEFT;
        {
            my $index = 271;
            loop (; ($index < $total); JR.inc('INT', $index, 1)) {
            $!jf_angleArray[$index] = JR.c('org::allbinary::math::Angle').new.jinit_Angle_1(JR.i16($index));
        }
        }
        self;
    }
    method getAt_1($index is copy) {
        my $adjustedIndex = $!jf_frameUtil.adjustAngleToFrameAngle_1($index);
        return $!jf_angleArray[$adjustedIndex];
    }
    method getClosestDirection_1($angle is copy) {
        if ((((($angle >= 315) && ($angle < 360))) || ((($angle >= 0) && ($angle < 45))))) {
            return $!jf_UP;
        } elsif ((($angle >= 45) && ($angle < 135))) {
            return $!jf_RIGHT;
        } elsif ((($angle >= 135) && ($angle < 225))) {
            return $!jf_DOWN;
        } elsif ((($angle >= 225) && ($angle < 315))) {
            return $!jf_LEFT;
        }
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getGeneralDirection_0() {
        return $!jf_NOT_ANGLE;
    }
    method main_1($args is copy) {
        $jci_AngleFactory or org::allbinary::math::AngleFactory.jclinit;
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < 360); JR.inc('INT', $index, 1)) {
            $stringMaker.appendint_1($index).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_FORWARD_SLASH).appendshort_1($angleFactory.getClosestDirection_1($index).getValue_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        }
        }
        JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0().putF_3($stringMaker.toString_0(), 'main', 'main');
    }
}


JR.register('org::allbinary::math::AngleFactory', org::allbinary::math::AngleFactory);

