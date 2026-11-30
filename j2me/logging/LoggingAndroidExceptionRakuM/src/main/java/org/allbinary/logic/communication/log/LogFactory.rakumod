# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogFactory;

class org::allbinary::logic::communication::log::LogFactory is java::lang::Object {

    submethod TWEAK() { $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit; }

    method jclinit() {
        return if $jci_LogFactory;
        $jci_LogFactory = True;
    }

    method initFields_LogFactory() {
        self;
    }

    method jinit_LogFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogFactory();
        self;
    }
    method getInstance_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        return JR.c('org::allbinary::logic::communication::log::Log').new.jinit_Log_4($specialMessage, $anyType, $functionName, $exception);
    }
    method getInstanceF_3($specialMessage is copy, $anyType is copy, $functionName is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        return Any;
    }
    method getInstanceSE_4($specialMessage is copy, $className is copy, $functionName is copy, $exception is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        return JR.c('org::allbinary::logic::communication::log::LogFactory').getInstance_4($specialMessage, $className, $functionName, $exception);
    }
}


JR.register('org::allbinary::logic::communication::log::LogFactory', org::allbinary::logic::communication::log::LogFactory);

