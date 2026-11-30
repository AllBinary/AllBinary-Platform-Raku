# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_Validation;

class org::allbinary::logic::control::validate::Validation is java::lang::Object does org::allbinary::logic::control::validate::ValidationInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_Validation or org::allbinary::logic::control::validate::Validation.jclinit; }

    method jclinit() {
        return if $jci_Validation;
        $jci_Validation = True;
    }

    method initFields_Validation() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_Validation_0() {
        self.jinit_Object_0();
        self.initFields_Validation();
        self;
    }
    method isValid_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method toValidationInfoNode_1($document is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method toValidationInfoDoc_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method validationInfo_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::control::validate::Validation', org::allbinary::logic::control::validate::Validation);

