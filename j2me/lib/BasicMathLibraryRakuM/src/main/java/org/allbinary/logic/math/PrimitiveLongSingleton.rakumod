# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimitiveLongSingleton;
my $jsf_PrimitiveLongSingleton__instance = Any;

class org::allbinary::logic::math::PrimitiveLongSingleton is java::lang::Object {
    has $.jf_UNK is rw = Any;
    has $.jf_NUMBER_ARRAY is rw = Any;
    has $.jf_NUMBER_CHAR_ARRAY is rw = Any;
    has $.jf_NUMBER_CHAR_ARRAYS is rw = Any;
    has $.jf_ZERO is rw = Any;

    submethod TWEAK() { $jci_PrimitiveLongSingleton or org::allbinary::logic::math::PrimitiveLongSingleton.jclinit; }

    method jclinit() {
        return if $jci_PrimitiveLongSingleton;
        $jci_PrimitiveLongSingleton = True;
        $jsf_PrimitiveLongSingleton__instance = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').new.jinit_PrimitiveLongSingleton_0();
    }
    method jsget_instance() is rw { $jci_PrimitiveLongSingleton or org::allbinary::logic::math::PrimitiveLongSingleton.jclinit; $jsf_PrimitiveLongSingleton__instance }

    method initFields_PrimitiveLongSingleton() {
        $!jf_UNK = [85, 110, 107,];
        $!jf_NUMBER_ARRAY = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9,];
        $!jf_NUMBER_CHAR_ARRAY = [48, 49, 50, 51, 52, 53, 54, 55, 56, 57,];
        $!jf_NUMBER_CHAR_ARRAYS = [[48,], [49,], [50,], [51,], [52,], [53,], [54,], [55,], [56,], [57,],];
        $!jf_ZERO = [$!jf_NUMBER_CHAR_ARRAY[0],];
        self;
    }

    method jinit_PrimitiveLongSingleton_0() {
        self.jinit_Object_0();
        self.initFields_PrimitiveLongSingleton();
        self;
    }
    method getInstance_0() {
        $jci_PrimitiveLongSingleton or org::allbinary::logic::math::PrimitiveLongSingleton.jclinit;
        return $jsf_PrimitiveLongSingleton__instance;
    }
    method getNumberFromChar_1($numberAsChar is copy) {
        my $size = $!jf_NUMBER_CHAR_ARRAY.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (($!jf_NUMBER_CHAR_ARRAY[$index] == $numberAsChar)) {
                return $!jf_NUMBER_ARRAY[$index];
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('numberAsChar was not in array: ').appendchar_1($numberAsChar).toString_0()));
    }
}


JR.register('org::allbinary::logic::math::PrimitiveLongSingleton', org::allbinary::logic::math::PrimitiveLongSingleton);

