# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogUtil;
my $jsf_LogUtil__instance = Any;

class org::allbinary::logic::communication::log::LogUtil is java::lang::Object {
    has $.jf_logger is rw = Any;
    has $.jf_logFormatUtil is rw = Any;

    submethod TWEAK() { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; }

    method jclinit() {
        return if $jci_LogUtil;
        $jci_LogUtil = True;
        $jsf_LogUtil__instance = JR.c('org::allbinary::logic::communication::log::LogUtil').new.jinit_LogUtil_0();
    }
    method jsget_instance() is rw { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; $jsf_LogUtil__instance }

    method initFields_LogUtil() {
        $!jf_logger = JR.c('java::util::logging::Logger').getLogger_1(JR.classOf('org::allbinary::logic::communication::log::LogUtil').getName_0());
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
        self.put_4($specialMessage, $anyType, $functionName, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method putFS_3($specialMessage is copy, $className is copy, $functionName is copy) {
        self.putS_4($specialMessage, $className, $functionName, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method put_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        {
            my $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
            my $clazz = JR.getClass($anyType);
            if ((($clazz.getName_0()).defined)) {
                $className = $clazz.getName_0();
            }
            my $message = $!jf_logFormatUtil.getS_3($className, $functionName, $specialMessage);
            if ((($exception).defined)) {
                $!jf_logger.log_3(JR.c('java::util::logging::Level').jsget_SEVERE, $message, $exception);
            } else {
                $!jf_logger.log_2(JR.c('java::util::logging::Level').jsget_INFO, $message);
            }
            CATCH { default {
                my $jcaughtN70059 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70059, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70059;
                } else {
                    JR.throw($jcaughtN70059);
                }
            } }
        }
    }
    method putS_4($specialMessage is copy, $className is copy, $functionName is copy, $exception is copy) {
        {
            my $message = $!jf_logFormatUtil.getS_3($className, $functionName, $specialMessage);
            if ((($exception).defined)) {
                $!jf_logger.log_3(JR.c('java::util::logging::Level').jsget_SEVERE, $message, $exception);
            } else {
                $!jf_logger.log_2(JR.c('java::util::logging::Level').jsget_INFO, $message);
            }
            CATCH { default {
                my $jcaughtN70628 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70628, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70628;
                } else {
                    JR.throw($jcaughtN70628);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::LogUtil', org::allbinary::logic::communication::log::LogUtil);

