# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_InitException;

class org::allbinary::business::init::InitException is java::lang::Exception {

    submethod TWEAK() { $jci_InitException or org::allbinary::business::init::InitException.jclinit; }

    method jclinit() {
        return if $jci_InitException;
        $jci_InitException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_InitException() {
        self;
    }
    method jinit_InitException_0() {
        self.jinit_Exception_0();
        self.initFields_InitException();
        self;
    }
    method jinit_InitException_1($msg is copy) {
        self.jinit_Exception_1($msg);
        self.initFields_InitException();
        self;
    }
}


JR.register('org::allbinary::business::init::InitException', org::allbinary::business::init::InitException);

