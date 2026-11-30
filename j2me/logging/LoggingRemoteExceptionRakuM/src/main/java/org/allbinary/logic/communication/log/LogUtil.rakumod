# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogUtil;
my $jsf_LogUtil__instance = Any;

class org::allbinary::logic::communication::log::LogUtil is java::lang::Object {
    has $.jf_MESSAGE is rw = Any;
    has $.jf_isFirstException is rw = False;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_stringBuffer is rw = Any;

    submethod TWEAK() { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; }

    method jclinit() {
        return if $jci_LogUtil;
        $jci_LogUtil = True;
        $jsf_LogUtil__instance = JR.c('org::allbinary::logic::communication::log::LogUtil').new.jinit_LogUtil_0();
    }
    method jsget_instance() is rw { $jci_LogUtil or org::allbinary::logic::communication::log::LogUtil.jclinit; $jsf_LogUtil__instance }

    method initFields_LogUtil() {
        $!jf_MESSAGE = 'message';
        $!jf_isFirstException = True;
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(200000);
        $!jf_stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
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
    }
    method putFS_3($specialMessage is copy, $className is copy, $functionName is copy) {
    }
    method put_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        if ((($exception).defined)) {
            if ((JR.getClass($exception).getName_0().compareTo_1(JR.classOf('org::apache::xmlrpc::XmlRpcException').getName_0()) == 0)) {
                return;
            }
            if ((JR.getClass($exception).getName_0().compareTo_1(JR.classOf('java::io::IOException').getName_0()) == 0)) {
                return;
            }
            if (($!jf_isFirstException || $!jf_timeDelayHelper.isTimeTNT_0())) {
                my $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
                $!jf_isFirstException = False;
                if (((($anyType).defined) && ((JR.getClass($anyType).getName_0()).defined))) {
                    $className = JR.newString(JR.getClass($anyType).getName_0());
                }
                my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
                {
                    JR.c('java::lang::System').jsget_out.println_1('Eeeek');
                    if ((!($!jf_abeClientInformation).defined)) {
                        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                    }
                    my $hashtable = $!jf_abeClientInformation.toHashtable_0();
                    $!jf_stringBuffer.delete_2(0, $!jf_stringBuffer.length_0());
                    $!jf_stringBuffer.append_1($message);
                    $!jf_stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
                    $!jf_stringBuffer.append_1(JR.c('org::allbinary::canvas::SpecialMessageUtil').getInstance_0().get_0());
                    $hashtable.put_2($!jf_MESSAGE, $!jf_stringBuffer.toString_0());
                    JR.c('org::allbinary::logic::communication::log::XmlRpcRemoteLogClient').new.jinit_XmlRpcRemoteLogClient_1($!jf_abeClientInformation).get_1($hashtable);
                    CATCH { default {
                        my $jcaughtN70947 = JR.caught($_);
                        if (True) {
                            my $e = $jcaughtN70947;
                    JR.c('java::lang::System').jsget_out.println_1('Exception');
                    $e.printStackTrace_0();
                        } else {
                            JR.throw($jcaughtN70947);
                        }
                    } }
                }
            }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::LogUtil', org::allbinary::logic::communication::log::LogUtil);

