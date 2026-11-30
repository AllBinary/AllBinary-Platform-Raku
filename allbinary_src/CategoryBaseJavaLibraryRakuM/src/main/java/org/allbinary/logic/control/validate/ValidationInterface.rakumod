# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
my $jci_ValidationInterface;

role org::allbinary::logic::control::validate::ValidationInterface {
}

class org::allbinary::logic::control::validate::ValidationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ValidationInterface;
        $jci_ValidationInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::logic::control::validate::ValidationInterface', org::allbinary::logic::control::validate::ValidationInterface);
JR.register('org::allbinary::logic::control::validate::ValidationInterface_jstatics', org::allbinary::logic::control::validate::ValidationInterface_jstatics);
#jdeclare: isValid_0 toValidationInfoNode_1 toValidationInfoDoc_0 validationInfo_0

