# Generated Code Do Not Modify
# package org.allbinary.logic.java.byteutil
use v6.d;
need JR;
need java::lang::Object;
my $jci_ByteUtil;
my $jsf_ByteUtil__instance = Any;

class org::allbinary::logic::java::byteutil::ByteUtil is java::lang::Object {

    submethod TWEAK() { $jci_ByteUtil or org::allbinary::logic::java::byteutil::ByteUtil.jclinit; }

    method jclinit() {
        return if $jci_ByteUtil;
        $jci_ByteUtil = True;
        $jsf_ByteUtil__instance = JR.c('org::allbinary::logic::java::byteutil::ByteUtil').new.jinit_ByteUtil_0();
    }
    method jsget_instance() is rw { $jci_ByteUtil or org::allbinary::logic::java::byteutil::ByteUtil.jclinit; $jsf_ByteUtil__instance }

    method initFields_ByteUtil() {
        self;
    }
    method getInstance_0() {
        $jci_ByteUtil or org::allbinary::logic::java::byteutil::ByteUtil.jclinit;
        return $jsf_ByteUtil__instance;
    }
    method jinit_ByteUtil_0() {
        self.jinit_Object_0();
        self.initFields_ByteUtil();
        self;
    }
    method xor_2($array is copy, $mask is copy) {
        my $bytes = JR.newArray($array.elems, 0);
        my $size = $array.elems;
        my $index = 0;
        my $currentByte = 0;
        while (($index < $size)) {
            $currentByte = $array[$index];
            $bytes[$index] = JR.i8((($currentByte +^ $mask)));
            JR.inc('INT', $index, 1);
        }
        return $bytes;
    }
    method not_1($array is copy) {
        my $bytes = JR.newArray($array.elems, 0);
        my $size = $array.elems;
        my $index = 0;
        while (($index < $size)) {
            $bytes[$index] = JR.i8((+^$array[$index]));
            JR.inc('INT', $index, 1);
        }
        return $bytes;
    }
    method xorByte_2($array is copy, $index is copy) {
        my $mask = 0;
        if (($index == 0)) {
            $mask = 1;
        }
        if (($index == 1)) {
            $mask = 2;
        }
        if (($index == 2)) {
            $mask = 4;
        }
        if (($index == 3)) {
            $mask = 8;
        }
        if (($index == 4)) {
            $mask = 16;
        }
        if (($index == 5)) {
            $mask = 32;
        }
        if (($index == 6)) {
            $mask = 64;
        }
        if (($index == 7)) {
            $mask = JR.i8(JR.i32(-127));
        }
        return self.xor_2($array, $mask);
    }
    method compare_2($newByteArray is copy, $oldByteArray is copy) {
        if (($newByteArray.elems != $oldByteArray.elems)) {
            return False;
        } else {
        }
        my $size = $newByteArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (($newByteArray[$index] != $oldByteArray[$index])) {
                return False;
            }
        }
        }
        return True;
    }
    method compareWithStats_4($newByteArray is copy, $newSize is copy, $oldByteArray is copy, $stats is copy) {
        if (($newSize != $oldByteArray.elems)) {
            $stats[0] = JR.i32(-1);
            $stats[2] = $newSize;
            $stats[3] = $oldByteArray.elems;
            return False;
        } else {
            $stats[0] = $newSize;
        }
        $stats[1] = 0;
        my $size = $newSize;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (($newByteArray[$index] != $oldByteArray[$index])) {
                return False;
            }
            JR.inc('INT', $stats[1], 1);
        }
        }
        return True;
    }
}


JR.register('org::allbinary::logic::java::byteutil::ByteUtil', org::allbinary::logic::java::byteutil::ByteUtil);

