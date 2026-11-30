# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShippingMethodsData;
my $jsf_ShippingMethodsData__SHIPPINGMETHODSORDERSUMMARIES = 'SHIPPINGMETHODS_ORDERSUMMARIES';
my $jsf_ShippingMethodsData__SHIPPINGMETHODORDERSUMMARY = 'SHIPPINGMETHOD_ORDERSUMMARY';
my $jsf_ShippingMethodsData__SHIPPINGMETHODS = 'SHIPPINGMETHODS';
my $jsf_ShippingMethodsData__NAME = 'SHIPPINGMETHODS_NAME';
my $jsf_ShippingMethodsData__SHIPPINGCOST = 'SHIPPINGMETHOD_SHIPPINGCOST';
my $jsf_ShippingMethodsData__TAXRATE = 'SHIPPINGMETHOD_TAXRATE';
my $jsf_ShippingMethodsData__SUBTOTAL = 'SHIPPINGMETHOD_SUBTOTAL';
my $jsf_ShippingMethodsData__TAX = 'SHIPPINGMETHOD_TAX';
my $jsf_ShippingMethodsData__TOTAL = 'SHIPPINGMETHOD_TOTAL';

class org::allbinary::business::user::commerce::shipping::ShippingMethodsData is java::lang::Object {

    submethod TWEAK() { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; }

    method jclinit() {
        return if $jci_ShippingMethodsData;
        $jci_ShippingMethodsData = True;
    }
    method jsget_SHIPPINGMETHODSORDERSUMMARIES() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__SHIPPINGMETHODSORDERSUMMARIES }
    method jsget_SHIPPINGMETHODORDERSUMMARY() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__SHIPPINGMETHODORDERSUMMARY }
    method jsget_SHIPPINGMETHODS() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__SHIPPINGMETHODS }
    method jsget_NAME() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__NAME }
    method jsget_SHIPPINGCOST() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__SHIPPINGCOST }
    method jsget_TAXRATE() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__TAXRATE }
    method jsget_SUBTOTAL() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__SUBTOTAL }
    method jsget_TAX() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__TAX }
    method jsget_TOTAL() is rw { $jci_ShippingMethodsData or org::allbinary::business::user::commerce::shipping::ShippingMethodsData.jclinit; $jsf_ShippingMethodsData__TOTAL }

    method initFields_ShippingMethodsData() {
        self;
    }

    method jinit_ShippingMethodsData_0() {
        self.jinit_Object_0();
        self.initFields_ShippingMethodsData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', org::allbinary::business::user::commerce::shipping::ShippingMethodsData);

