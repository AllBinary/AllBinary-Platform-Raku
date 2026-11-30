# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogUtil;
my $jsf_LogUtil__instance = Any;

class org::allbinary::logic::communication::log::LogUtil is java::lang::Object {

    submethod TWEAK() { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; }

    method jclinit() {
        return if $jci_LogUtil;
        $jci_LogUtil = True;
        $jsf_LogUtil__instance = JR.c('org::allbinary::logic::communication::log::LogUtil').new.jinit_LogUtil_0();
    }
    method jsget_instance() is rw { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; $jsf_LogUtil__instance }

    method initFields_LogUtil() {
        self;
    }
    method getInstance_0() {
        $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit;
        return $jsf_LogUtil__instance;
    }
    method jinit_LogUtil_0() {
        self.jinit_Object_0();
        self.initFields_LogUtil();
        self;
    }
    method putL_1($log is copy) {
        my $specialMessage = $log.getSpecialMessage_0();
        my $anyType = $log.getObject_0();
        my $functionName = $log.getFunctionName_0();
        my $exception = $log.getThrowable_0();
        self.put_4($specialMessage, $anyType, $functionName, $exception);
    }
    method putF_3($specialMessage is copy, $anyType is copy, $functionName is copy) {
        JR.c('org::allbinary::log::FileLog').put_3($specialMessage, $anyType, $functionName);
    }
    method putFS_3($specialMessage is copy, $className is copy, $functionName is copy) {
        JR.c('org::allbinary::log::FileLog').put_3($specialMessage, $className, $functionName);
    }
    method put_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        JR.c('org::allbinary::log::FileLog').put_4($specialMessage, $anyType, $functionName, $exception);
    }
}


JR.register('org::allbinary::logic::communication::log::LogUtil', org::allbinary::logic::communication::log::LogUtil);

