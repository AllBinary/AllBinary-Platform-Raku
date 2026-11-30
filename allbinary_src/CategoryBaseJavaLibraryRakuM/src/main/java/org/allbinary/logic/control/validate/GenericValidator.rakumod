# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::ValidatorBase;
my $jci_GenericValidator;

class org::allbinary::logic::control::validate::GenericValidator is org::allbinary::logic::control::validate::ValidatorBase {

    submethod TWEAK() { $jci_GenericValidator or org::allbinary::logic::control::validate::GenericValidator.jclinit; }

    method jclinit() {
        return if $jci_GenericValidator;
        $jci_GenericValidator = True;
        org::allbinary::logic::control::validate::ValidatorBase.jclinit;
    }

    method initFields_GenericValidator() {
        self;
    }
    method jinit_GenericValidator_0() {
        self.jinit_ValidatorBase_0();
        self.initFields_GenericValidator();
        self;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
}


JR.register('org::allbinary::logic::control::validate::GenericValidator', org::allbinary::logic::control::validate::GenericValidator);

