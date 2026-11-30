# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_ArrayUtil;
my $jsf_ArrayUtil__instance = Any;

class org::allbinary::util::ArrayUtil is java::lang::Object {
    has $.jf_mathUtil is rw = Any;

    submethod TWEAK() { $jci_ArrayUtil or org::allbinary::util::ArrayUtil.jclinit; }

    method jclinit() {
        return if $jci_ArrayUtil;
        $jci_ArrayUtil = True;
        $jsf_ArrayUtil__instance = JR.c('org::allbinary::util::ArrayUtil').new.jinit_ArrayUtil_0();
    }
    method jsget_instance() is rw { $jci_ArrayUtil or org::allbinary::util::ArrayUtil.jclinit; $jsf_ArrayUtil__instance }

    method initFields_ArrayUtil() {
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        self;
    }

    method jinit_ArrayUtil_0() {
        self.jinit_Object_0();
        self.initFields_ArrayUtil();
        self;
    }
    method getInstance_0() {
        $jci_ArrayUtil or org::allbinary::util::ArrayUtil.jclinit;
        return $jsf_ArrayUtil__instance;
    }
    method copyOf_2($original is copy, $newLength is copy) {
        return self.copyOfType_3($original, $newLength, JR.getClass($original));
    }
    method copyOfType_3($original is copy, $newLength is copy, $newType is copy) {
        my $copy = JR.newArray($newLength, Any);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOfbyte_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOfshort_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOfint_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOflong_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOfchar_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOffloat_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0e0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOfdouble_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, 0e0);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method copyOfboolean_2($original is copy, $newLength is copy) {
        my $copy = JR.newArray($newLength, False);
        JR.c('java::lang::System').arraycopy_5($original, 0, $copy, 0, $!jf_mathUtil.min_2($original.elems, $newLength));
        return $copy;
    }
    method reverse_1($intArray is copy) {
        my $length = JR.i32($intArray.elems - 1);
        my $temp = 0;
        my $size = JR.idiv($length, 2);
        {
            my $index = 0;
            loop (; ($index <= $size); JR.inc('INT', $index, 1)) {
            $temp = $intArray[$index];
            $intArray[$index] = $intArray[JR.i32($length - $index)];
            $intArray[JR.i32($length - $index)] = $temp;
        }
        }
    }
    method flip_3($intArray is copy, $width is copy, $height is copy) {
        my $length = JR.i32($height - 1);
        my $temp = 0;
        my $index = 0;
        my $rowIndex = 0;
        {
            my $y = 0;
            loop (; ($y <= JR.idiv($length, 2)); JR.inc('INT', $y, 1)) {
            {
                my $x = 0;
                loop (; ($x < $width); JR.inc('INT', $x, 1)) {
                $rowIndex = (JR.i32((JR.i32($length - $y)) * $width));
                $index = JR.i32($x + (JR.i32($y * $width)));
                $temp = $intArray[$index];
                $intArray[$index] = $intArray[JR.i32($rowIndex + $x)];
                $intArray[JR.i32($rowIndex + $x)] = $temp;
            }
            }
        }
        }
    }
    method toStringFromTwoDimensionaArray_1($twoDimensionalIntArray is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $endIndex = $twoDimensionalIntArray.elems;
        my $endIndex2 = $twoDimensionalIntArray[0].elems;
        {
            my $index = 0;
            loop (; ($index < $endIndex); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1($commonSeps.jf_BRACE_OPEN);
            {
                my $index2 = 0;
                loop (; ($index2 < $endIndex2); JR.inc('INT', $index2, 1)) {
                $stringBuffer.appendint_1(JR.d2i($twoDimensionalIntArray[$index][$index2]));
                $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
            }
            }
            $stringBuffer.append_1($commonSeps.jf_BRACE_CLOSE);
            $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        }
        }
        return $stringBuffer.toString_0();
    }
    method toStringFromObjectArray_1($objectArray is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $objectArray.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($objectArray[$index]));
            $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
        }
        }
        return $stringBuffer.toString_0();
    }
    method toStringFromByteArray_1($byteArray is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $byteArray.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.appendbyte_1($byteArray[$index]);
            $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::util::ArrayUtil', org::allbinary::util::ArrayUtil);

