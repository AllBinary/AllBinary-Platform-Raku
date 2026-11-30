# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
my $jci_ValidatorBaseInterface;

role org::allbinary::logic::control::validate::ValidatorBaseInterface {
}

class org::allbinary::logic::control::validate::ValidatorBaseInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ValidatorBaseInterface;
        $jci_ValidatorBaseInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::logic::control::validate::ValidatorBaseInterface', org::allbinary::logic::control::validate::ValidatorBaseInterface);
JR.register('org::allbinary::logic::control::validate::ValidatorBaseInterface_jstatics', org::allbinary::logic::control::validate::ValidatorBaseInterface_jstatics);
#jdeclare: isValid_0 validationInfo_0 toHashtable_0 toList_0

