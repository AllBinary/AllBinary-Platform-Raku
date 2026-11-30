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
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($specialMessage, $anyType, $functionName, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method putOE_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        my $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        if (((JR.getClass($anyType).getName_0()).defined)) {
            $className = JR.newString(JR.getClass($anyType).getName_0());
        }
        my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
        JR.c('java::lang::System').jsget_out.print_1($jsf_PreLogUtil__LOG_SUCCESS);
        JR.c('java::lang::System').jsget_out.println_1($message);
    }
    method putS_3($specialMessage is copy, $className is copy, $functionName is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').putSE_4($specialMessage, $className, $functionName, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method putSE_4($specialMessage is copy, $className is copy, $functionName is copy, $exception is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
        JR.c('java::lang::System').jsget_out.print_1($jsf_PreLogUtil__LOG_SUCCESS);
        JR.c('java::lang::System').jsget_out.println_1($message);
    }
    method getClassName_1($anyType is copy) {
        $jci_PreLogUtil or org::allbinary::logic::communication::log::PreLogUtil.jclinit;
        return JR.getClass($anyType).getName_0();
    }
}


JR.register('org::allbinary::logic::communication::log::PreLogUtil', org::allbinary::logic::communication::log::PreLogUtil);

