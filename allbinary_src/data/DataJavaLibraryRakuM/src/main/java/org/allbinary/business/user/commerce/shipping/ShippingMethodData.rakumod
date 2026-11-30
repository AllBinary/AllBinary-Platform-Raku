# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShippingMethodData;
my $jsf_ShippingMethodData__DESCRIPTION = 'SHIPPINGMETHOD_DESCRIPTION';
my $jsf_ShippingMethodData__DEFAULT = 'SHIPPINGMETHOD_DEFAULT';
my $jsf_ShippingMethodData__NAME = 'SHIPPINGMETHOD_NAME';
my $jsf_ShippingMethodData__GROUP = 'SHIPPINGMETHOD_GROUP';
my $jsf_ShippingMethodData__COST = 'SHIPPINGMETHOD_COST';

class org::allbinary::business::user::commerce::shipping::ShippingMethodData is java::lang::Object {

    submethod TWEAK() { $jci_ShippingMethodData or org::allbinary::business::user::commerce::shipping::ShippingMethodData.jclinit; }

    method jclinit() {
        return if $jci_ShippingMethodData;
        $jci_ShippingMethodData = True;
    }
    method jsget_DESCRIPTION() is rw { $jci_ShippingMethodData or org::allbinary::business::user::commerce::shipping::ShippingMethodData.jclinit; $jsf_ShippingMethodData__DESCRIPTION }
    method jsget_DEFAULT() is rw { $jci_ShippingMethodData or org::allbinary::business::user::commerce::shipping::ShippingMethodData.jclinit; $jsf_ShippingMethodData__DEFAULT }
    method jsget_NAME() is rw { $jci_ShippingMethodData or org::allbinary::business::user::commerce::shipping::ShippingMethodData.jclinit; $jsf_ShippingMethodData__NAME }
    method jsget_GROUP() is rw { $jci_ShippingMethodData or org::allbinary::business::user::commerce::shipping::ShippingMethodData.jclinit; $jsf_ShippingMethodData__GROUP }
    method jsget_COST() is rw { $jci_ShippingMethodData or org::allbinary::business::user::commerce::shipping::ShippingMethodData.jclinit; $jsf_ShippingMethodData__COST }

    method initFields_ShippingMethodData() {
        self;
    }
    method jinit_ShippingMethodData_0() {
        self.jinit_Object_0();
        self.initFields_ShippingMethodData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::ShippingMethodData', org::allbinary::business::user::commerce::shipping::ShippingMethodData);

