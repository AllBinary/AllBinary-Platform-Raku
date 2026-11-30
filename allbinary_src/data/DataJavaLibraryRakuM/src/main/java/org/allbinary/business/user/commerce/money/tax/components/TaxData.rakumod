# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax.components
use v6.d;
need JR;
need java::lang::Object;
my $jci_TaxData;
my $jsf_TaxData__NAME = 'TAX_NAME';
my $jsf_TaxData__RATE = 'TAX_RATE';

class org::allbinary::business::user::commerce::money::tax::components::TaxData is java::lang::Object {

    submethod TWEAK() { $jci_TaxData or org::allbinary::business::user::commerce::money::tax::components::TaxData.jclinit; }

    method jclinit() {
        return if $jci_TaxData;
        $jci_TaxData = True;
    }
    method jsget_NAME() is rw { $jci_TaxData or org::allbinary::business::user::commerce::money::tax::components::TaxData.jclinit; $jsf_TaxData__NAME }
    method jsget_RATE() is rw { $jci_TaxData or org::allbinary::business::user::commerce::money::tax::components::TaxData.jclinit; $jsf_TaxData__RATE }

    method initFields_TaxData() {
        self;
    }
    method jinit_TaxData_0() {
        self.jinit_Object_0();
        self.initFields_TaxData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::tax::components::TaxData', org::allbinary::business::user::commerce::money::tax::components::TaxData);

