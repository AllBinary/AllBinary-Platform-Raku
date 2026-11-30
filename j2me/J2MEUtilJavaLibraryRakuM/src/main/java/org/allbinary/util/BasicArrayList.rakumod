# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicArrayList;
my $jsf_BasicArrayList__SIZE = ', Size: ';

class org::allbinary::util::BasicArrayList is java::lang::Object {
    has $.jf_arrayUtil is rw = Any;
    has $.jf_objectArray is rw = Any;
    has $.jf_currentIndex is rw = 0;

    submethod TWEAK() { $jci_BasicArrayList or org::allbinary::util::BasicArrayList.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayList;
        $jci_BasicArrayList = True;
    }
    method jsget_SIZE() is rw { $jci_BasicArrayList or org::allbinary::util::BasicArrayList.jclinit; $jsf_BasicArrayList__SIZE }

    method initFields_BasicArrayList() {
        $!jf_arrayUtil = JR.c('org::allbinary::util::ArrayUtil').getInstance_0();
        $!jf_currentIndex = 0;
        self;
    }
    method jinit_BasicArrayList_1($objectArray is copy) {
        self.jinit_Object_0();
        self.initFields_BasicArrayList();
        $!jf_objectArray = $objectArray;
        self;
    }
    method addAt_2($index is copy, $element is copy) {
        if ((($index > $!jf_currentIndex) || ($index < 0))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_INDEX_LABEL);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($jsf_BasicArrayList__SIZE);
            $stringBuffer.appendint_1($!jf_currentIndex);
            JR.throw(JR.c('java::lang::IndexOutOfBoundsException').new.jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()));
        }
        self.ensureCapacity_1(JR.i32($!jf_currentIndex + 1));
        JR.c('java::lang::System').arraycopy_5($!jf_objectArray, $index, $!jf_objectArray, JR.i32($index + 1), JR.i32($!jf_currentIndex - $index));
        $!jf_objectArray[$index] = $element;
        JR.inc('INT', $!jf_currentIndex, 1);
    }
    method add_1($anyType is copy) {
        self.ensureCapacity_1(JR.i32($!jf_currentIndex + 1));
        $!jf_objectArray[JR.postInc('INT', $!jf_currentIndex, 1)] = $anyType;
        return True;
    }
    method removeAt_1($index is copy) {
        if (($index >= $!jf_currentIndex)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_INDEX_LABEL);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($jsf_BasicArrayList__SIZE);
            $stringBuffer.appendint_1($!jf_currentIndex);
            JR.throw(JR.c('java::lang::IndexOutOfBoundsException').new.jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()));
        }
        my $oldValue = $!jf_objectArray[$index];
        my $numMoved = JR.i32(JR.i32($!jf_currentIndex - $index) - 1);
        if (($numMoved > 0)) {
            JR.c('java::lang::System').arraycopy_5($!jf_objectArray, JR.i32($index + 1), $!jf_objectArray, $index, $numMoved);
        }
        $!jf_objectArray[JR.inc('INT', $!jf_currentIndex, -1)] = Any;
        return $oldValue;
    }
    method remove_1($anyType is copy) {
        if ((!($anyType).defined)) {
            {
                my $index = 0;
                loop (; ($index < $!jf_currentIndex); JR.inc('INT', $index, 1)) {
                if ((!($!jf_objectArray[$index]).defined)) {
                    my $numMoved = JR.i32(JR.i32($!jf_currentIndex - $index) - 1);
                    if (($numMoved > 0)) {
                        JR.c('java::lang::System').arraycopy_5($!jf_objectArray, JR.i32($index + 1), $!jf_objectArray, $index, $numMoved);
                    }
                    $!jf_objectArray[JR.inc('INT', $!jf_currentIndex, -1)] = Any;
                    return True;
                }
            }
            }
        } else {
            {
                my $index = 0;
                loop (; ($index < $!jf_currentIndex); JR.inc('INT', $index, 1)) {
                if (((JR.same($anyType, $!jf_objectArray[$index])) || $anyType.equals_1($!jf_objectArray[$index]))) {
                    my $numMoved = JR.i32(JR.i32($!jf_currentIndex - $index) - 1);
                    if (($numMoved > 0)) {
                        JR.c('java::lang::System').arraycopy_5($!jf_objectArray, JR.i32($index + 1), $!jf_objectArray, $index, $numMoved);
                    }
                    $!jf_objectArray[JR.inc('INT', $!jf_currentIndex, -1)] = Any;
                    return True;
                }
            }
            }
        }
        return False;
    }
    method removeAll2_1($list is copy) {
        my $result = True;
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (self.remove_1($list.get_1($index))) {
            } else {
                $result = False;
            }
        }
        }
        return $result;
    }
    method addAll2_1($list is copy) {
        self.ensureCapacity_1(JR.arith('PLUS', $!jf_currentIndex, $list.jf_currentIndex));
        my $listSize = $list.jf_currentIndex;
        {
            my $index = 0;
            loop (; ($index < $listSize); JR.inc('INT', $index, 1)) {
            $!jf_objectArray[JR.postInc('INT', $!jf_currentIndex, 1)] = $list.jf_objectArray[$index];
        }
        }
        return True;
    }
    method addAllList_1($list is copy) {
        my $newObjectArray = $list.toArray_0();
        return self.addAll_1($newObjectArray);
    }
    method addAll_1($newObjectArray is copy) {
        my $numSize = $newObjectArray.elems;
        self.ensureCapacity_1(JR.i32($!jf_currentIndex + $numSize));
        JR.c('java::lang::System').arraycopy_5($newObjectArray, 0, $!jf_objectArray, $!jf_currentIndex, $numSize);
        $!jf_currentIndex = JR.i32($!jf_currentIndex + $numSize);
        return ($numSize != 0);
    }
    method ensureCapacity_1($minSize is copy) {
        my $oldCapacity = $!jf_objectArray.elems;
        if (($minSize > $oldCapacity)) {
            my $newCapacity = JR.i32((JR.shr((JR.i32($oldCapacity * 3)), 1)) + 1);
            if (($newCapacity < $minSize)) {
                $newCapacity = $minSize;
            }
            $!jf_objectArray = $!jf_arrayUtil.copyOf_2($!jf_objectArray, $newCapacity);
        }
    }
    method trimToSize_0() {
        my $oldCapacity = $!jf_objectArray.elems;
        if (($!jf_currentIndex < $oldCapacity)) {
            $!jf_objectArray = $!jf_arrayUtil.copyOf_2($!jf_objectArray, $!jf_currentIndex);
        }
    }
    method indexOf_1($anyType is copy) {
        if ((!($anyType).defined)) {
            {
                my $i = 0;
                loop (; ($i < $!jf_currentIndex); JR.inc('INT', $i, 1)) {
                if ((!($!jf_objectArray[$i]).defined)) {
                    return $i;
                }
            }
            }
        } else {
            {
                my $i = 0;
                loop (; ($i < $!jf_currentIndex); JR.inc('INT', $i, 1)) {
                if ($anyType.equals_1($!jf_objectArray[$i])) {
                    return $i;
                }
            }
            }
        }
        return JR.i32(-1);
    }
    method lastIndexOf_1($anyType is copy) {
        if ((!($anyType).defined)) {
            {
                my $i = JR.i32($!jf_currentIndex - 1);
                loop (; ($i >= 0); JR.inc('INT', $i, -1)) {
                if ((!($!jf_objectArray[$i]).defined)) {
                    return $i;
                }
            }
            }
        } else {
            {
                my $i = JR.i32($!jf_currentIndex - 1);
                loop (; ($i >= 0); JR.inc('INT', $i, -1)) {
                if ($anyType.equals_1($!jf_objectArray[$i])) {
                    return $i;
                }
            }
            }
        }
        return JR.i32(-1);
    }
    method get_1($index is copy) {
        if (($index >= $!jf_currentIndex)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_INDEX_LABEL);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($jsf_BasicArrayList__SIZE);
            $stringBuffer.appendint_1($!jf_currentIndex);
            JR.throw(JR.c('java::lang::IndexOutOfBoundsException').new.jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()));
        }
        return $!jf_objectArray[$index];
    }
    method set_2($index is copy, $element is copy) {
        if (($index >= $!jf_currentIndex)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_INDEX_LABEL);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($jsf_BasicArrayList__SIZE);
            $stringBuffer.appendint_1($!jf_currentIndex);
            JR.throw(JR.c('java::lang::IndexOutOfBoundsException').new.jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()));
        }
        my $oldValue = $!jf_objectArray[$index];
        $!jf_objectArray[$index] = $element;
        return $oldValue;
    }
    method clear_0() {
        {
            my $i = 0;
            loop (; ($i < $!jf_currentIndex); JR.inc('INT', $i, 1)) {
            $!jf_objectArray[$i] = Any;
        }
        }
        $!jf_currentIndex = 0;
    }
    method size_0() {
        return $!jf_currentIndex;
    }
    method isEmpty_0() {
        return ($!jf_currentIndex == 0);
    }
    method contains_1($anyType is copy) {
        return (self.indexOf_1($anyType) >= 0);
    }
    method toArray_0() {
        return $!jf_arrayUtil.copyOf_2($!jf_objectArray, $!jf_currentIndex);
    }
    method toArrayType_1($objectArray is copy) {
        if (($objectArray.elems < $!jf_currentIndex)) {
            return $!jf_arrayUtil.copyOfType_3($!jf_objectArray, $!jf_currentIndex, JR.getClass($objectArray));
        }
        JR.c('java::lang::System').arraycopy_5($!jf_objectArray, 0, $objectArray, 0, $!jf_currentIndex);
        if (($objectArray.elems > $!jf_currentIndex)) {
            $objectArray[$!jf_currentIndex] = Any;
        }
        return $objectArray;
    }
    method clone_0() {
        my $size = self.size_0();
        my $list = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($size);
        my $anyType = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $anyType = $!jf_objectArray[$index];
            $list.add_1($anyType);
        }
        }
        return $list;
    }
    method toString_0() {
        my $COMMA_SEP = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = 0;
            loop (; ($index < $!jf_currentIndex); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1($!jf_objectArray[$index].toString_0());
            $stringBuffer.append_1($COMMA_SEP);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::util::BasicArrayList', org::allbinary::util::BasicArrayList);

