# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_SmallIntegerSingletonFactory;
my $jsf_SmallIntegerSingletonFactory__instance = Any;

class org::allbinary::logic::math::SmallIntegerSingletonFactory is java::lang::Object {
    has $.jf_NEGATIVE_MAX is rw = 0;
    has $.jf_POSITIVE_MAX is rw = 0;
    has $.jf_INTEGER_ARRAY is rw = Any;
    has $.jf_STRING_ARRAY is rw = Any;
    has $.jf_MIN is rw = 0;
    has $.jf_lastMin is rw = 0;
    has $.jf_lastNegativeMin is rw = 0;

    submethod TWEAK() { $jci_SmallIntegerSingletonFactory or org::allbinary::logic::math::SmallIntegerSingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_SmallIntegerSingletonFactory;
        $jci_SmallIntegerSingletonFactory = True;
        $jsf_SmallIntegerSingletonFactory__instance = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').new.jinit_SmallIntegerSingletonFactory_0();
    }
    method jsget_instance() is rw { $jci_SmallIntegerSingletonFactory or org::allbinary::logic::math::SmallIntegerSingletonFactory.jclinit; $jsf_SmallIntegerSingletonFactory__instance }

    method initFields_SmallIntegerSingletonFactory() {
        $!jf_NEGATIVE_MAX = 500;
        $!jf_POSITIVE_MAX = JR.i32(0x2D1);
        $!jf_INTEGER_ARRAY = JR.newArray(JR.i32($!jf_NEGATIVE_MAX + $!jf_POSITIVE_MAX), Any);
        $!jf_STRING_ARRAY = JR.newArray(JR.i32($!jf_NEGATIVE_MAX + $!jf_POSITIVE_MAX), Any);
        $!jf_MIN = 0;
        $!jf_lastMin = 0;
        $!jf_lastNegativeMin = 0;
        self;
    }
    method getInstance_0() {
        $jci_SmallIntegerSingletonFactory or org::allbinary::logic::math::SmallIntegerSingletonFactory.jclinit;
        return $jsf_SmallIntegerSingletonFactory__instance;
    }
    method getMin_0() {
        my $minAllowed = self.getMinAllowed_0();
        if (($!jf_MIN <= $minAllowed)) {
            if (JR.c('org::allbinary::J2MEUtil').isJ2ME_0()) {
            } elsif (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                $logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Android InputFactory was initialized before GameMidlet: ').appendint_1($!jf_MIN).toString_0(), self, 'getMin');
                self.initWithRange_2(JR.i32(0x291), 6);
            } else {
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                $logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ').appendint_1($!jf_MIN).toString_0(), self, 'getMin');
                self.initWithRange_2(JR.i32(0x2D0), 6);
            }
        }
        if (($!jf_MIN <= $minAllowed)) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.put_4('This means you loaded the InputFactory before determining the platform input size requirements.', self, 'getMin', JR.c('java::lang::Exception').new.jinit_Exception_0());
        }
        return $!jf_MIN;
    }
    method getMinAllowed_0() {
        if (JR.c('org::allbinary::J2MEUtil').isJ2ME_0()) {
            return 0;
        } else {
            if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
                return JR.i32(0x101);
            } else {
                return 23;
            }
        }
    }
    method initWithRange_2($value is copy, $negativeValue is copy) {
        {
            my $index = JR.i32($value - 1);
            loop (; ($index >= $!jf_lastMin); JR.inc('INT', $index, -1)) {
            $!jf_INTEGER_ARRAY[JR.i32($index + $!jf_NEGATIVE_MAX)] = $index;
        }
        }
        {
            my $index = JR.i32($negativeValue - 1);
            loop (; ($index >= $!jf_lastNegativeMin); JR.inc('INT', $index, -1)) {
            $!jf_INTEGER_ARRAY[$index] = JR.i32(-$index);
        }
        }
        if (($!jf_lastMin < $value)) {
            $!jf_lastMin = $value;
            $!jf_MIN = $value;
        }
        if (($!jf_lastNegativeMin < $negativeValue)) {
            $!jf_lastNegativeMin = $negativeValue;
        }
    }
    method init_0() {
        if ((($!jf_lastMin < $!jf_POSITIVE_MAX) || ($!jf_lastNegativeMin < $!jf_NEGATIVE_MAX))) {
            {
                my $index = JR.i32($!jf_POSITIVE_MAX - 1);
                loop (; ($index >= $!jf_lastMin); JR.inc('INT', $index, -1)) {
                $!jf_INTEGER_ARRAY[JR.i32($index + $!jf_NEGATIVE_MAX)] = $index;
            }
            }
            {
                my $index = JR.i32($!jf_NEGATIVE_MAX - 1);
                loop (; ($index >= $!jf_lastNegativeMin); JR.inc('INT', $index, -1)) {
                $!jf_INTEGER_ARRAY[$index] = JR.i32(-$index);
            }
            }
            $!jf_lastMin = $!jf_POSITIVE_MAX;
            $!jf_MIN = $!jf_lastMin;
            $!jf_lastNegativeMin = $!jf_NEGATIVE_MAX;
        }
    }
    method jinit_SmallIntegerSingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_SmallIntegerSingletonFactory();
        self.initWithRange_2(23, 0);
        self;
    }
    method getAt_1($index is copy) {
        return $!jf_INTEGER_ARRAY[JR.i32($index + $!jf_NEGATIVE_MAX)];
    }
    method getAtNoThrow_1($index is copy) {
        if ((JR.i32($index + $!jf_NEGATIVE_MAX) > JR.i32($!jf_INTEGER_ARRAY.elems - 1))) {
            return $!jf_INTEGER_ARRAY[JR.i32(JR.i32(-1) + $!jf_NEGATIVE_MAX)];
        }
        return $!jf_INTEGER_ARRAY[JR.i32($index + $!jf_NEGATIVE_MAX)];
    }
    method createInstance_1($index is copy) {
        my $integer = self.getAt_1($index);
        if ((!($integer).defined)) {
            $integer = $index;
        }
        return $integer;
    }
    method getString_1($index is copy) {
        my $i = JR.i32($index + $!jf_NEGATIVE_MAX);
        if ((!($!jf_STRING_ARRAY[$i]).defined)) {
            $!jf_STRING_ARRAY[$i] = $!jf_INTEGER_ARRAY[$i].toString_0();
        }
        return $!jf_STRING_ARRAY[$i];
    }
}


JR.register('org::allbinary::logic::math::SmallIntegerSingletonFactory', org::allbinary::logic::math::SmallIntegerSingletonFactory);

