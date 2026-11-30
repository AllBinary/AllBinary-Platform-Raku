# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_ExceptionFactory;

class org::allbinary::logic::communication::log::ExceptionFactory is java::lang::Object {

    submethod TWEAK() { $jci_ExceptionFactory or org::allbinary::logic::communication::log::ExceptionFactory.jclinit; }

    method jclinit() {
        return if $jci_ExceptionFactory;
        $jci_ExceptionFactory = True;
    }

    method initFields_ExceptionFactory() {
        self;
    }

    method jinit_ExceptionFactory_0() {
        self.jinit_Object_0();
        self.initFields_ExceptionFactory();
        self;
    }
    method createThrowable_1($message is copy) {
        $jci_ExceptionFactory or org::allbinary::logic::communication::log::ExceptionFactory.jclinit;
        return JR.c('java::lang::Throwable').new.jinit_Throwable_1($message);
    }
}


JR.register('org::allbinary::logic::communication::log::ExceptionFactory', org::allbinary::logic::communication::log::ExceptionFactory);

