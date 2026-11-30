# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_TsUtil;
my $jsf_TsUtil__instance = Any;

class org::allbinary::TsUtil is java::lang::Object {

    submethod TWEAK() { $jci_TsUtil or org::allbinary::TsUtil.jclinit; }

    method jclinit() {
        return if $jci_TsUtil;
        $jci_TsUtil = True;
        $jsf_TsUtil__instance = JR.c('org::allbinary::TsUtil').new.jinit_TsUtil_0();
    }
    method jsget_instance() is rw { $jci_TsUtil or org::allbinary::TsUtil.jclinit; $jsf_TsUtil__instance }

    method initFields_TsUtil() {
        self;
    }

    method jinit_TsUtil_0() {
        self.jinit_Object_0();
        self.initFields_TsUtil();
        self;
    }
    method getInstance_0() {
        $jci_TsUtil or org::allbinary::TsUtil.jclinit;
        return $jsf_TsUtil__instance;
    }
    method longBitsToDouble_1($bits is copy) {
        return JR.c('java::lang::Double').longBitsToDouble_1($bits);
    }
    method intBitsToFloat_1($bits is copy) {
        return JR.c('java::lang::Float').intBitsToFloat_1($bits);
    }
    method hashCode_1($anyType is copy) {
        return $anyType.hashCode_0();
    }
    method waitFor_2($any is copy, $timeoutMillis is copy) {
        my $anyType = $any;
        $anyType.wait_1($timeoutMillis);
    }
    method getRecord_2($anyType is copy, $recordId is copy) {
        my $recordStore = $anyType;
        my $data = Any;
        {;
            $data = JR.newArray($recordStore.getRecordSize_1($recordId), 0);
            $recordStore.getRecord_3($recordId, $data, 0);
        }
        return (($data.elems < 1) ?? JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY !! $data);
    }
    method compareTo_2($a is copy, $b is copy) {
        return $a.compareTo_1($b);
    }
    method equalIgnoreCase_2($a is copy, $b is copy) {
        return $a.equalsIgnoreCase_1($b);
    }
    method equalsNotstring_2($anyType is copy, $object2 is copy) {
        return $anyType.equals_1($object2);
    }
    method getClassClassLoader_1($anyType is copy) {
        return JR.getClass($anyType).getClassLoader_0();
    }
    method toNumberFromChar_1($value is copy) {
        return $value;
    }
    method toNumber_1($value is copy) {
        return $value;
    }
    method getByteArray_1($string is copy) {
        return $string.getBytes_0();
    }
    method isItemListener_1($owner is copy) {
        if (JR.instanceOf($owner, JR.c('javax::microedition::lcdui::Form'))) {
            return True;
        } else {
            return False;
        }
    }
    method gc_0() {
        JR.c('java::lang::System').gc_0();
    }
}


JR.register('org::allbinary::TsUtil', org::allbinary::TsUtil);

