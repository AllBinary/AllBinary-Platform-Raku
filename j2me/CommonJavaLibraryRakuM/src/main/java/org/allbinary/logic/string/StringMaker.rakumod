# Generated Code Do Not Modify
# package org.allbinary.logic.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_StringMaker;

class org::allbinary::logic::string::StringMaker is java::lang::Object {
    has $.jf_charArray is rw = Any;
    has $.jf_currentLength is rw = 0;

    submethod TWEAK() { $jci_StringMaker or org::allbinary::logic::string::StringMaker.jclinit; }

    method jclinit() {
        return if $jci_StringMaker;
        $jci_StringMaker = True;
    }

    method initFields_StringMaker() {
        self;
    }
    method jinit_StringMaker_0() {
        self.jinit_Object_0();
        self.initFields_StringMaker();
        $!jf_charArray = JR.newArray(20, 0);
        self;
    }
    method append_1($string is copy) {
        my $stringLength = $string.length_0();
        self.ensureCapacity_1(JR.i32($!jf_currentLength + $stringLength));
        $string.getChars_4(0, $stringLength, $!jf_charArray, $!jf_currentLength);
        $!jf_currentLength = JR.i32($!jf_currentLength + $stringLength);
        return self;
    }
    method appendchar_1($c is copy) {
        self.ensureCapacity_1(JR.i32($!jf_currentLength + 1));
        $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = $c;
        return self;
    }
    method appendCharArray_3($charArray is copy, $start is copy, $end is copy) {
        self.ensureCapacity_1(JR.i32($!jf_currentLength + (JR.i32($end - $start))));
        {
            my $index = $start;
            loop (; ($index < $end); JR.inc('INT', $index, 1)) {
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = $charArray[$index];
        }
        }
        return self;
    }
    method appendbyte_1($b is copy) {
        self.append_1(JR.c('java::lang::Integer').toString_1($b));
        return self;
    }
    method appendshort_1($b is copy) {
        self.append_1(JR.c('java::lang::Integer').toString_1($b));
        return self;
    }
    method appendint_1($i is copy) {
        self.append_1(JR.c('java::lang::Integer').toString_1($i));
        return self;
    }
    method appendlong_1($l is copy) {
        self.append_1(JR.c('java::lang::Long').toString_1($l));
        return self;
    }
    method appendfloat_1($f is copy) {
        self.append_1(JR.c('java::lang::Float').toString_1($f));
        return self;
    }
    method appendboolean_1($bool is copy) {
        if ($bool) {
            self.ensureCapacity_1(JR.i32($!jf_currentLength + 4));
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 116;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 114;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 117;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 101;
        } else {
            self.ensureCapacity_1(JR.i32($!jf_currentLength + 5));
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 102;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 97;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 108;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 115;
            $!jf_charArray[JR.postInc('INT', $!jf_currentLength, 1)] = 101;
        }
        return self;
    }
    method ensureCapacity_1($minSize is copy) {
        my $oldCapacity = $!jf_charArray.elems;
        if (($minSize > $oldCapacity)) {
            my $newCapacity = JR.i32($oldCapacity * 3);
            if (($newCapacity < $minSize)) {
                $newCapacity = $minSize;
            }
            my $copy = JR.newArray($newCapacity, 0);
            my $min = self.min_2($!jf_charArray.elems, $newCapacity);
            JR.c('java::lang::System').arraycopy_5($!jf_charArray, 0, $copy, 0, $min);
            $!jf_charArray = $copy;
        }
    }
    method min_2($value is copy, $value2 is copy) {
        return ((($value <= $value2)) ?? $value !! $value2);
    }
    method delete_2($start is copy, $end is copy) {
        $!jf_currentLength = JR.i32($!jf_currentLength - (JR.i32($end - $start)));
        return self;
    }
    method length_0() {
        return $!jf_currentLength;
    }
    method toString_0() {
        return JR.newString($!jf_charArray, 0, $!jf_currentLength);
    }
}


JR.register('org::allbinary::logic::string::StringMaker', org::allbinary::logic::string::StringMaker);

