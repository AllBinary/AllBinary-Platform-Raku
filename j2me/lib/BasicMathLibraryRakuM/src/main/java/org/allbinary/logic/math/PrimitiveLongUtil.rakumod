# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimitiveLongUtil;

class org::allbinary::logic::math::PrimitiveLongUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_powerOfTen is rw = 0;
    has $.jf_maxValue is rw = 0;
    has $.jf_maxDigits is rw = 0;
    has $.jf_charArray is rw = Any;
    has $.jf_currentTotalDigits is rw = 0;
    has $.jf_primitiveLongSingleton is rw = Any;

    submethod TWEAK() { $jci_PrimitiveLongUtil or org::allbinary::logic::math::PrimitiveLongUtil.jclinit; }

    method jclinit() {
        return if $jci_PrimitiveLongUtil;
        $jci_PrimitiveLongUtil = True;
    }

    method initFields_PrimitiveLongUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_primitiveLongSingleton = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').getInstance_0();
        self;
    }
    method createPowerOfTen_1($powerOfTen is copy) {
        $jci_PrimitiveLongUtil or org::allbinary::logic::math::PrimitiveLongUtil.jclinit;
        my $primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').new.jinit_PrimitiveLongUtil_2($powerOfTen, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
        if ((JR.irem($powerOfTen, 10) != 0)) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $primitiveLongUtil, $commonStrings.jf_CONSTRUCTOR, JR.c('java::lang::Exception').new.jinit_Exception_1('Max must be power of 10'));
        }
        return $primitiveLongUtil;
    }
    method jinit_PrimitiveLongUtil_2($powerOfTen is copy, $unused is copy) {
        self.jinit_Object_0();
        self.initFields_PrimitiveLongUtil();
        $!jf_maxDigits = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0().getTotalDigits_1($powerOfTen);
        $!jf_powerOfTen = $powerOfTen;
        $!jf_maxValue = JR.i32((JR.i32($powerOfTen * 10)) - 1);
        $!jf_charArray = JR.newArray($!jf_maxDigits, 0);
        self;
    }
    method getCharArray_1($value is copy) {
        if (($value < 10)) {
            self.setCurrentTotalDigits_1(1);
            return $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAYS[$value];
        }
        if (($value > $!jf_maxValue)) {
            self.setCurrentTotalDigits_1(3);
            return $!jf_primitiveLongSingleton.jf_UNK;
        }
        my $index = 0;
        my $div = $!jf_powerOfTen;
        my $lastValue = 0;
        while (($div >= 1)) {
            my $digit = JR.idiv((JR.i32($value - $lastValue)), $div);
            if ((($digit >= 0) && ($digit < 10))) {
                if ((($digit == 0) && ($index == 0))) {
                } else {
                    $!jf_charArray[JR.postInc('INT', $index, 1)] = $!jf_primitiveLongSingleton.jf_NUMBER_CHAR_ARRAY[$digit];
                }
                $lastValue = JR.i32($lastValue + JR.i32($digit * $div));
            }
            $div = JR.idiv($div, 10);
        }
        self.setCurrentTotalDigits_1($index);
        return $!jf_charArray;
    }
    method setCurrentTotalDigits_1($currentTotalDigits is copy) {
        $!jf_currentTotalDigits = $currentTotalDigits;
    }
    method getCurrentTotalDigits_0() {
        return $!jf_currentTotalDigits;
    }
    method getMaxDigits_0() {
        return $!jf_maxDigits;
    }
}


JR.register('org::allbinary::logic::math::PrimitiveLongUtil', org::allbinary::logic::math::PrimitiveLongUtil);

