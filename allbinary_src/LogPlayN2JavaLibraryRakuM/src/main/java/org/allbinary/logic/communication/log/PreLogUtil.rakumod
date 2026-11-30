# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_PreLogUtil;
my $jsf_PreLogUtil__LOG_SUCCESS = 'org.allbinary: ';

class org::allbinary::logic::communication::log::PreLogUtil is java::lang::Object {

    submethod TWEAK() { $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit; }

    method jclinit() {
        return if $jci_PreLogUtil;
        $jci_PreLogUtil = True;
    }
    method jsget_LOG_SUCCESS() is rw { $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit; $jsf_PreLogUtil__LOG_SUCCESS }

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
        my $className = JR.c('org::allbinary::logic::communication::log::PreLogUtil').getClassName_1($anyType);
        if ((!($className).defined)) {
            $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        }
        $className = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($className).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_FORWARD_SLASH).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($anyType)).toString_0();
        my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().getS_3($className, $functionName, $specialMessage);
        JR.c('playn::core::PlayN').getInstance_0().log_0().debug_1((JR.s($jsf_PreLogUtil__LOG_SUCCESS) ~ JR.s($message)));
    }
    method putOE_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        my $className = JR.c('org::allbinary::logic::communication::log::PreLogUtil').getClassName_1($anyType);
        if ((!($className).defined)) {
            $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        }
        $className = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($className).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_FORWARD_SLASH).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($anyType)).toString_0();
        my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
        JR.c('playn::core::PlayN').getInstance_0().log_0().error_2((JR.s($jsf_PreLogUtil__LOG_SUCCESS) ~ JR.s($message)), $exception);
    }
    method putS_3($specialMessage is copy, $className is copy, $functionName is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().getS_3($className, $functionName, $specialMessage);
        JR.c('playn::core::PlayN').getInstance_0().log_0().debug_1((JR.s($jsf_PreLogUtil__LOG_SUCCESS) ~ JR.s($message)));
    }
    method putSE_4($specialMessage is copy, $className is copy, $functionName is copy, $exception is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
        JR.c('playn::core::PlayN').getInstance_0().log_0().error_2((JR.s($jsf_PreLogUtil__LOG_SUCCESS) ~ JR.s($message)), $exception);
    }
    method getClassName_1($anyType is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        JR.abstractMethod('getClassName');
    }
}


JR.register('org::allbinary::logic::communication::log::PreLogUtil', org::allbinary::logic::communication::log::PreLogUtil);
#jdeclare: getClassName_1

