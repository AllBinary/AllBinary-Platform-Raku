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
    method compareTo_2($a is copy, $b is copy) {
        return $a.compareTo_1($b);
    }
}


JR.register('org::allbinary::TsUtil', org::allbinary::TsUtil);

