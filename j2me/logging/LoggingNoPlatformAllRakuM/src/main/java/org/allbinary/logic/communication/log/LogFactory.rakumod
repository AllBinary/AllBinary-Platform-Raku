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
    method getInstanceNoF_3($specialMessage is copy, $anyType is copy, $exception is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getInstance_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getInstanceF_3($specialMessage is copy, $anyType is copy, $functionName is copy) {
        $jci_LogFactory or org::allbinary::logic::communication::log::LogFactory.jclinit;
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::communication::log::LogFactory', org::allbinary::logic::communication::log::LogFactory);

