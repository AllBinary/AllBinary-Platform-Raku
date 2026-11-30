# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogUtil;
my $jsf_LogUtil__instance = Any;
my $jsf_LogUtil__LOG_SUCCESS = 'org.allbinary: ';

class org::allbinary::logic::communication::log::LogUtil is java::lang::Object {
    has $.jf_logFormatUtil is rw = Any;

    submethod TWEAK() { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; }

    method jclinit() {
        return if $jci_LogUtil;
        $jci_LogUtil = True;
        $jsf_LogUtil__instance = JR.c('org::allbinary::logic::communication::log::LogUtil').new.jinit_LogUtil_0();
    }
    method jsget_instance() is rw { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; $jsf_LogUtil__instance }
    method jsget_LOG_SUCCESS() is rw { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; $jsf_LogUtil__LOG_SUCCESS }

    method initFields_LogUtil() {
        $!jf_logFormatUtil = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0();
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
        my $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        if (((JR.getClass($anyType).getName_0()).defined)) {
            $className = JR.newString(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.getClass($anyType).getName_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON).append_1(JR.c('java::lang::Integer').toHexString_1(JR.c('org::allbinary::logic::TsUtil').getInstance_0().hashCode_1($anyType))).toString_0());
        }
        my $message = $!jf_logFormatUtil.getS_3($className, $functionName, $specialMessage);
        JR.c('java::lang::System').jsget_out.print_1($jsf_LogUtil__LOG_SUCCESS);
        JR.c('java::lang::System').jsget_out.println_1($message);
    }
    method putFS_3($specialMessage is copy, $className is copy, $functionName is copy) {
        $className = JR.newString(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($className).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON).append_1(JR.c('java::lang::Integer').toHexString_1(JR.c('org::allbinary::logic::TsUtil').getInstance_0().hashCode_1(self.jf_anyType))).toString_0());
        my $message = $!jf_logFormatUtil.getS_3($className, $functionName, $specialMessage);
        JR.c('java::lang::System').jsget_out.print_1($jsf_LogUtil__LOG_SUCCESS);
        JR.c('java::lang::System').jsget_out.println_1($message);
    }
    method put_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        my $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        if (((JR.getClass($anyType).getName_0()).defined)) {
            $className = JR.newString(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.getClass($anyType).getName_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON).append_1(JR.c('java::lang::Integer').toHexString_1(JR.c('org::allbinary::logic::TsUtil').getInstance_0().hashCode_1($anyType))).toString_0());
        }
        my $message = $!jf_logFormatUtil.get_4($className, $functionName, $specialMessage, $exception);
        JR.c('java::lang::System').jsget_out.print_1($jsf_LogUtil__LOG_SUCCESS);
        JR.c('java::lang::System').jsget_out.println_1($message);
    }
}


JR.register('org::allbinary::logic::communication::log::LogUtil', org::allbinary::logic::communication::log::LogUtil);

