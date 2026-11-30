# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax.modules
use v6.d;
need JR;
need java::lang::Object;
my $jci_TaxModuleInterface;

role org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface {
}

class org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TaxModuleInterface;
        $jci_TaxModuleInterface = True;
    }
    
    
}


JR.register('org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface', org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface);
JR.register('org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface_jstatics', org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface_jstatics);
#jdeclare: getTaxRate_2 isValid_2

