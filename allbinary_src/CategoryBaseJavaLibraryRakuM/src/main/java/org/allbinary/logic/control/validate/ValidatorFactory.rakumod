# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
my $jci_ValidatorFactory;

class org::allbinary::logic::control::validate::ValidatorFactory is java::lang::Object {

    submethod TWEAK() { $jci_ValidatorFactory or org::allbinary::logic::control::validate::ValidatorFactory.jclinit; }

    method jclinit() {
        return if $jci_ValidatorFactory;
        $jci_ValidatorFactory = True;
    }

    method initFields_ValidatorFactory() {
        self;
    }
    method jinit_ValidatorFactory_0() {
        self.jinit_Object_0();
        self.initFields_ValidatorFactory();
        self;
    }
}


JR.register('org::allbinary::logic::control::validate::ValidatorFactory', org::allbinary::logic::control::validate::ValidatorFactory);

