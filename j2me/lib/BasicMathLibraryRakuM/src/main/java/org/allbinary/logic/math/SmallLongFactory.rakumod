# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_SmallLongFactory;
my $jsf_SmallLongFactory__instance = Any;

class org::allbinary::logic::math::SmallLongFactory is java::lang::Object {
    has $.jf_NEGATIVE_MAX is rw = 0;
    has $.jf_POSITIVE_MAX is rw = 0;
    has $.jf_INTEGER_ARRAY is rw = Any;
    has $.jf_STRING_ARRAY is rw = Any;
    has $.jf_MIN is rw = 0;
    has $.jf_lastMin is rw = 0;
    has $.jf_lastNegativeMin is rw = 0;

    submethod TWEAK() { $jci_SmallLongFactory or org::allbinary::logic::math::SmallLongFactory.jclinit; }

    method jclinit() {
        return if $jci_SmallLongFactory;
        $jci_SmallLongFactory = True;
        $jsf_SmallLongFactory__instance = JR.c('org::allbinary::logic::math::SmallLongFactory').new.jinit_SmallLongFactory_0();
    }
    method jsget_instance() is rw { $jci_SmallLongFactory or org::allbinary::logic::math::SmallLongFactory.jclinit; $jsf_SmallLongFactory__instance }

    method initFields_SmallLongFactory() {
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
        $jci_SmallLongFactory or org::allbinary::logic::math::SmallLongFactory.jclinit;
        return $jsf_SmallLongFactory__instance;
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
        if ((!($!jf_INTEGER_ARRAY[0]).defined)) {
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
                $!jf_lastNegativeMin = $!jf_NEGATIVE_MAX;
            }
        }
    }
    method jinit_SmallLongFactory_0() {
        self.jinit_Object_0();
        self.initFields_SmallLongFactory();
        self;
    }
    method getInstanceNoThrow_1($index is copy) {
        if ((JR.i64($index + $!jf_NEGATIVE_MAX) > JR.i32($!jf_INTEGER_ARRAY.elems - 1))) {
            return $!jf_INTEGER_ARRAY[JR.i32(JR.i32(-1) + $!jf_NEGATIVE_MAX)];
        }
        return $!jf_INTEGER_ARRAY[JR.i32((JR.i32($index)) + $!jf_NEGATIVE_MAX)];
    }
    method getString_1($index is copy) {
        my $i = JR.i32($index + $!jf_NEGATIVE_MAX);
        if ((!($!jf_STRING_ARRAY[$i]).defined)) {
            $!jf_STRING_ARRAY[$i] = $!jf_INTEGER_ARRAY[$i].toString_0();
        }
        return $!jf_STRING_ARRAY[$i];
    }
}


JR.register('org::allbinary::logic::math::SmallLongFactory', org::allbinary::logic::math::SmallLongFactory);

