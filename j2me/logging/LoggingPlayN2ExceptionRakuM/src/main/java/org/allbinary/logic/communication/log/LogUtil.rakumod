# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogUtil;
my $jsf_LogUtil__instance = Any;

class org::allbinary::logic::communication::log::LogUtil is java::lang::Object {
    has $.jf_logFormatUtil is rw = Any;
    has $.jf_LOG_SUCCESS is rw = Any;

    submethod TWEAK() { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; }

    method jclinit() {
        return if $jci_LogUtil;
        $jci_LogUtil = True;
        $jsf_LogUtil__instance = JR.c('org::allbinary::logic::communication::log::LogUtil').new.jinit_LogUtil_0();
    }
    method jsget_instance() is rw { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; $jsf_LogUtil__instance }

    method initFields_LogUtil() {
        $!jf_logFormatUtil = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0();
        $!jf_LOG_SUCCESS = 'org.allbinary: ';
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
        if ((!($log).defined)) {
            return;
        }
        my $specialMessage = $log.getSpecialMessage_0();
        my $anyType = $log.getObject_0();
        my $functionName = $log.getFunctionName_0();
        my $exception = $log.getThrowable_0();
        self.put_4($specialMessage, $anyType, $functionName, $exception);
    }
    method putF_3($specialMessage is copy, $anyType is copy, $functionName is copy) {
        my $className = JR.c('org::allbinary::logic::communication::log::PreLogUtil').getClassName_1($anyType);
        if ((!($className).defined)) {
            $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        }
        my $message = $!jf_logFormatUtil.getS_3($className, $functionName, $specialMessage);
        my $playN = JR.c('playn::core::PlayN').getInstance_0();
        $playN.log_0().debug_1((JR.s($!jf_LOG_SUCCESS) ~ JR.s($message)));
    }
    method putFS_3($specialMessage is copy, $className is copy, $functionName is copy) {
        my $message = $!jf_logFormatUtil.getS_3($className, $functionName, $specialMessage);
        my $playN = JR.c('playn::core::PlayN').getInstance_0();
        $playN.log_0().debug_1((JR.s($!jf_LOG_SUCCESS) ~ JR.s($message)));
    }
    method put_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        my $className = JR.c('org::allbinary::logic::communication::log::PreLogUtil').getClassName_1($anyType);
        if ((!($className).defined)) {
            $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        }
        my $message = $!jf_logFormatUtil.get_4($className, $functionName, $specialMessage, $exception);
        my $playN = JR.c('playn::core::PlayN').getInstance_0();
        if ((($exception).defined)) {
            $playN.log_0().error_2((JR.s($!jf_LOG_SUCCESS) ~ JR.s($message)), $exception);
        } else {
            $playN.log_0().debug_1((JR.s($!jf_LOG_SUCCESS) ~ JR.s($message)));
        }
    }
}


JR.register('org::allbinary::logic::communication::log::LogUtil', org::allbinary::logic::communication::log::LogUtil);

