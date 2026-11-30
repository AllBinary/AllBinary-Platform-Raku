# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogFormatUtil;
my $jsf_LogFormatUtil__instance = Any;

class org::allbinary::logic::communication::log::LogFormatUtil is java::lang::Object {
    has $.jf_timeStampUtil is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_LOG_ERROR is rw = Any;
    has $.jf_EMPTY is rw = Any;
    has $.jf_STACK_TRACE is rw = Any;
    has $.jf_TIME is rw = Any;
    has $.jf_CLASS_NAME is rw = Any;
    has $.jf_FUNCTION_CALL is rw = Any;
    has $.jf_SPECIAL_MESSAGE is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_exceptionUtil is rw = Any;
    has $.jf_nullUtil is rw = Any;

    submethod TWEAK() { $jci_LogFormatUtil or org::allbinary::logic::communication::log::LogFormatUtil.jclinit; }

    method jclinit() {
        return if $jci_LogFormatUtil;
        $jci_LogFormatUtil = True;
        $jsf_LogFormatUtil__instance = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').new.jinit_LogFormatUtil_0();
    }
    method jsget_instance() is rw { $jci_LogFormatUtil or org::allbinary::logic::communication::log::LogFormatUtil.jclinit; $jsf_LogFormatUtil__instance }

    method initFields_LogFormatUtil() {
        $!jf_timeStampUtil = JR.c('org::allbinary::time::TimeStampUtil').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_NONE = 'None';
        $!jf_LOG_ERROR = "\nLog-Error: ";
        $!jf_EMPTY = 'Empty';
        $!jf_STACK_TRACE = "\nStack Trace: ";
        $!jf_TIME = 'Time: ';
        $!jf_CLASS_NAME = $!jf_commonSeps.jf_SPACE;
        $!jf_FUNCTION_CALL = JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP;
        $!jf_SPECIAL_MESSAGE = '> ';
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_exceptionUtil = JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0();
        $!jf_nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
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
        my $stringBuffer = self.getF_2($className, $functionName);
        $stringBuffer.append_1(self.getO_1($exception));
        $stringBuffer.append_1($!jf_SPECIAL_MESSAGE);
        $stringBuffer.append_1($specialMessage);
        $stringBuffer.append_1($!jf_commonSeps.jf_NEW_LINE);
        return $stringBuffer.toString_0();
    }
    method getS_3($className is copy, $functionName is copy, $specialMessage is copy) {
        my $stringBuffer = self.getF_2($className, $functionName);
        $stringBuffer.append_1($!jf_SPECIAL_MESSAGE);
        $stringBuffer.append_1($specialMessage);
        $stringBuffer.append_1($!jf_commonSeps.jf_NEW_LINE);
        return $stringBuffer.toString_0();
    }
    method getF_2($className is copy, $functionName is copy) {
        if ((!($functionName).defined)) {
            $functionName = $!jf_NONE;
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_TIME);
        $stringBuffer.append_1($!jf_timeStampUtil.getAsString_0());
        $stringBuffer.append_1($!jf_CLASS_NAME);
        $stringBuffer.append_1($className);
        $stringBuffer.append_1($!jf_FUNCTION_CALL);
        $stringBuffer.append_1($functionName);
        return $stringBuffer;
    }
    method getO_1($exception is copy) {
        if ((!JR.same($exception, $!jf_nullUtil.jf_NULL_OBJECT))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_LOG_ERROR);
            my $exceptionAsString = $exception.toString_0();
            if ((($exceptionAsString).defined)) {
                $stringBuffer.append_1($exceptionAsString);
            } else {
                $stringBuffer.append_1($!jf_EMPTY);
            }
            $stringBuffer.append_1($!jf_STACK_TRACE);
            if ((!JR.same($exception, $!jf_nullUtil.jf_NULL_OBJECT))) {
                $stringBuffer.append_1($!jf_exceptionUtil.getStackTrace_1($exception));
            } else {
                $stringBuffer.append_1($!jf_stringUtil.jf_NULL_STRING);
            }
            return $stringBuffer.toString_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
}


JR.register('org::allbinary::logic::communication::log::LogFormatUtil', org::allbinary::logic::communication::log::LogFormatUtil);

