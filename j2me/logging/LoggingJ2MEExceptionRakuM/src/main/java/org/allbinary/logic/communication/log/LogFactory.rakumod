# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogFactory;
my $jsf_LogFactory__LOG = Any;

class org::allbinary::logic::communication::log::LogFactory is java::lang::Object {

    submethod TWEAK() { $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit; }

    method jclinit() {
        return if $jci_LogFactory;
        $jci_LogFactory = True;
        $jsf_LogFactory__LOG = JR.c('org::allbinary::logic::communication::log::Log').new.jinit_Log_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method jsget_LOG() is rw { $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit; $jsf_LogFactory__LOG }

    method initFields_LogFactory() {
        self;
    }

    method jinit_LogFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogFactory();
        self;
    }
    method getInstanceD_0() {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
        return JR.c('org::allbinary::logic::communication::log::Log').new.jinit_Log_4($stringUtil.jf_EMPTY_STRING, $nullUtil.jf_NULL_OBJECT, $stringUtil.jf_EMPTY_STRING, $nullUtil.jf_NULL_OBJECT);
    }
    method getInstance_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        return JR.c('org::allbinary::logic::communication::log::Log').new.jinit_Log_4($specialMessage, $anyType, $functionName, $exception);
    }
    method getInstanceF_3($specialMessage is copy, $anyType is copy, $functionName is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        return $jsf_LogFactory__LOG;
    }
}


JR.register('org::allbinary::logic::communication::log::LogFactory', org::allbinary::logic::communication::log::LogFactory);

