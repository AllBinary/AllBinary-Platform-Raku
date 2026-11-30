# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_PreLogUtil;

class org::allbinary::logic::communication::log::PreLogUtil is java::lang::Object {

    submethod TWEAK() { $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit; }

    method jclinit() {
        return if $jci_PreLogUtil;
        $jci_PreLogUtil = True;
    }

    method initFields_PreLogUtil() {
        self;
    }
    method jinit_PreLogUtil_0() {
        self.jinit_Object_0();
        self.initFields_PreLogUtil();
        self;
    }
    method put_3($specialMessage is copy, $anyType is copy, $functionName is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($specialMessage, $anyType, $functionName, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method putOE_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method putSE_4($specialMessage is copy, $className is copy, $functionName is copy, $exception is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::communication::log::PreLogUtil', org::allbinary::logic::communication::log::PreLogUtil);

