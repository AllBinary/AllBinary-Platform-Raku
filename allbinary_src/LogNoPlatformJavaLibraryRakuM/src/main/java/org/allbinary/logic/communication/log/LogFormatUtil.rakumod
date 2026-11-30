# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogFormatUtil;
my $jsf_LogFormatUtil__instance = Any;

class org::allbinary::logic::communication::log::LogFormatUtil is java::lang::Object {

    submethod TWEAK() { $jci_LogFormatUtil or org::allbinary::logic::communication::log::LogFormatUtil.jclinit; }

    method jclinit() {
        return if $jci_LogFormatUtil;
        $jci_LogFormatUtil = True;
        $jsf_LogFormatUtil__instance = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').new.jinit_LogFormatUtil_0();
    }
    method jsget_instance() is rw { $jci_LogFormatUtil or org::allbinary::logic::communication::log::LogFormatUtil.jclinit; $jsf_LogFormatUtil__instance }

    method initFields_LogFormatUtil() {
        self;
    }
    method getInstance_0() {
        $jci_LogFormatUtil or org::allbinary::logic::communication::log::LogFormatUtil.jclinit;
        return $jsf_LogFormatUtil__instance;
    }
    method jinit_LogFormatUtil_0() {
        self.jinit_Object_0();
        self.initFields_LogFormatUtil();
        self;
    }
    method get_4($className is copy, $functionName is copy, $specialMessage is copy, $exception is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getS_3($className is copy, $functionName is copy, $specialMessage is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getO_1($exception is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::communication::log::LogFormatUtil', org::allbinary::logic::communication::log::LogFormatUtil);

