# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.affiliate.sales
use v6.d;
need JR;
need java::lang::Object;
my $jci_AffiliateSales;

class org::allbinary::business::advertisement::affiliate::sales::AffiliateSales is java::lang::Object {

    submethod TWEAK() { $jci_AffiliateSales or org::allbinary::business::advertisement::affiliate::sales::AffiliateSales.jclinit; }

    method jclinit() {
        return if $jci_AffiliateSales;
        $jci_AffiliateSales = True;
    }

    method initFields_AffiliateSales() {
        self;
    }
    method jinit_AffiliateSales_0() {
        self.jinit_Object_0();
        self.initFields_AffiliateSales();
        self;
    }
    method isValid_0() {
        return True;
    }
}


JR.register('org::allbinary::business::advertisement::affiliate::sales::AffiliateSales', org::allbinary::business::advertisement::affiliate::sales::AffiliateSales);

