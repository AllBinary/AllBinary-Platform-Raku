# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicViewData;
my $jsf_BasicViewData__instance = Any;

class org::allbinary::logic::visual::transform::info::BasicViewData is java::lang::Object {
    has $.jf_GENERICDIR is rw = Any;
    has $.jf_USERDIR is rw = Any;
    has $.jf_ADDRESSDIR is rw = Any;
    has $.jf_BILLINGADDRESSDIR is rw = Any;
    has $.jf_SHIPPINGADDRESSDIR is rw = Any;
    has $.jf_COMMERCEDIR is rw = Any;
    has $.jf_INVENTORYDIR is rw = Any;
    has $.jf_BASKETDIR is rw = Any;
    has $.jf_ITEMDIR is rw = Any;
    has $.jf_MONEYDIR is rw = Any;
    has $.jf_SHIPPINGDIR is rw = Any;
    has $.jf_ORDERDIR is rw = Any;
    has $.jf_ORDEREMAILDIR is rw = Any;
    has $.jf_ORDERHISTORYDIR is rw = Any;
    has $.jf_ORDERREVIEWDIR is rw = Any;
    has $.jf_PAYMENTDIR is rw = Any;
    has $.jf_GENERATIONDIR is rw = Any;
    has $.jf_PRODUCTSDIR is rw = Any;
    has $.jf_IGNOREXMLXSL is rw = Any;
    has $.jf_REVIEWORDERVIEWXSL is rw = Any;
    has $.jf_ORDERVIEWXSL is rw = Any;
    has $.jf_INVENTORYXSL is rw = Any;
    has $.jf_BASKETXSL is rw = Any;
    has $.jf_CHECKOUTBASKETXSL is rw = Any;
    has $.jf_MINIBASKETXSL is rw = Any;
    has $.jf_BILLINGADDRESSCHANGEFORMXSL is rw = Any;
    has $.jf_BILLINGADDRESSINPUTFORMXSL is rw = Any;
    has $.jf_BILLINGADDRESSVIEWXSL is rw = Any;
    has $.jf_SHIPPINGADDRESSCHANGEFORMXSL is rw = Any;
    has $.jf_SHIPPINGADDRESSINPUTFORMXSL is rw = Any;
    has $.jf_SHIPPINGADDRESSVIEWXSL is rw = Any;
    has $.jf_NEWTAXADDRESSXSL is rw = Any;
    has $.jf_EDITTAXADDRESSXSL is rw = Any;
    has $.jf_SHIPPINGMETHODSXSL is rw = Any;
    has $.jf_ORDERCUSTOMEREMAILVIEWXSL is rw = Any;
    has $.jf_ORDERMANAGEREMAILVIEWXSL is rw = Any;
    has $.jf_EDITCUSTOMERXSL is rw = Any;
    has $.jf_ORDERHISTORYXSL is rw = Any;
    has $.jf_PAYMENTVIEWXSL is rw = Any;
    has $.jf_SUMMARYXSL is rw = Any;
    has $.jf_PAYMENTGATEWAYOPTIONSXSL is rw = Any;
    has $.jf_MAKEPAYMENTVIEWXSL is rw = Any;

    submethod TWEAK() { $jci_BasicViewData or org::allbinary::logic::visual::transform::info::BasicViewData.jclinit; }

    method jclinit() {
        return if $jci_BasicViewData;
        $jci_BasicViewData = True;
        $jsf_BasicViewData__instance = JR.c('org::allbinary::logic::visual::transform::info::BasicViewData').new.jinit_BasicViewData_0();
    }
    method jsget_instance() is rw { $jci_BasicViewData or org::allbinary::logic::visual::transform::info::BasicViewData.jclinit; $jsf_BasicViewData__instance }

    method initFields_BasicViewData() {
        $!jf_GENERICDIR = 'generic/';
        $!jf_USERDIR = (JR.s($!jf_GENERICDIR) ~ JR.s('user/'));
        $!jf_ADDRESSDIR = (JR.s($!jf_USERDIR) ~ JR.s('address/'));
        $!jf_BILLINGADDRESSDIR = (JR.s($!jf_ADDRESSDIR) ~ JR.s('billing/'));
        $!jf_SHIPPINGADDRESSDIR = (JR.s($!jf_ADDRESSDIR) ~ JR.s('shipping/'));
        $!jf_COMMERCEDIR = (JR.s($!jf_USERDIR) ~ JR.s('commerce/'));
        $!jf_INVENTORYDIR = (JR.s($!jf_COMMERCEDIR) ~ JR.s('inventory/'));
        $!jf_BASKETDIR = (JR.s($!jf_INVENTORYDIR) ~ JR.s('basket/'));
        $!jf_ITEMDIR = (JR.s($!jf_INVENTORYDIR) ~ JR.s('item/'));
        $!jf_MONEYDIR = (JR.s($!jf_COMMERCEDIR) ~ JR.s('money/'));
        $!jf_SHIPPINGDIR = (JR.s($!jf_COMMERCEDIR) ~ JR.s('shipping/'));
        $!jf_ORDERDIR = (JR.s($!jf_INVENTORYDIR) ~ JR.s('order/'));
        $!jf_ORDEREMAILDIR = (JR.s($!jf_ORDERDIR) ~ JR.s('email/'));
        $!jf_ORDERHISTORYDIR = (JR.s($!jf_ORDERDIR) ~ JR.s('history/'));
        $!jf_ORDERREVIEWDIR = (JR.s($!jf_ORDERDIR) ~ JR.s('review/'));
        $!jf_PAYMENTDIR = (JR.s($!jf_MONEYDIR) ~ JR.s('payment/'));
        $!jf_GENERATIONDIR = (JR.s($!jf_GENERICDIR) ~ JR.s('generation/'));
        $!jf_PRODUCTSDIR = (JR.s($!jf_GENERICDIR) ~ JR.s('products/'));
        $!jf_IGNOREXMLXSL = (JR.s($!jf_GENERICDIR) ~ JR.s('ignoreXmlView.xsl'));
        $!jf_REVIEWORDERVIEWXSL = (JR.s($!jf_ORDERREVIEWDIR) ~ JR.s('reviewOrderView.xsl'));
        $!jf_ORDERVIEWXSL = $!jf_REVIEWORDERVIEWXSL;
        $!jf_INVENTORYXSL = (JR.s($!jf_INVENTORYDIR) ~ JR.s('inventory.xsl'));
        $!jf_BASKETXSL = (JR.s($!jf_BASKETDIR) ~ JR.s('basket.xsl'));
        $!jf_CHECKOUTBASKETXSL = (JR.s($!jf_BASKETDIR) ~ JR.s('staticBasket.xsl'));
        $!jf_MINIBASKETXSL = (JR.s($!jf_BASKETDIR) ~ JR.s('miniBasket.xsl'));
        $!jf_BILLINGADDRESSCHANGEFORMXSL = (JR.s($!jf_BILLINGADDRESSDIR) ~ JR.s('billingAddressChangeForm.xsl'));
        $!jf_BILLINGADDRESSINPUTFORMXSL = (JR.s($!jf_BILLINGADDRESSDIR) ~ JR.s('billingAddressInputForm.xsl'));
        $!jf_BILLINGADDRESSVIEWXSL = (JR.s($!jf_BILLINGADDRESSDIR) ~ JR.s('billingAddressView.xsl'));
        $!jf_SHIPPINGADDRESSCHANGEFORMXSL = (JR.s($!jf_SHIPPINGADDRESSDIR) ~ JR.s('shippingAddressChangeForm.xsl'));
        $!jf_SHIPPINGADDRESSINPUTFORMXSL = (JR.s($!jf_SHIPPINGADDRESSDIR) ~ JR.s('shippingAddressInputForm.xsl'));
        $!jf_SHIPPINGADDRESSVIEWXSL = (JR.s($!jf_SHIPPINGADDRESSDIR) ~ JR.s('shippingAddressView.xsl'));
        $!jf_NEWTAXADDRESSXSL = (JR.s($!jf_SHIPPINGADDRESSDIR) ~ JR.s('newTaxAddressView.xsl'));
        $!jf_EDITTAXADDRESSXSL = (JR.s($!jf_SHIPPINGADDRESSDIR) ~ JR.s('editTaxAddressView.xsl'));
        $!jf_SHIPPINGMETHODSXSL = (JR.s($!jf_SHIPPINGDIR) ~ JR.s('shippingMethods.xsl'));
        $!jf_ORDERCUSTOMEREMAILVIEWXSL = (JR.s($!jf_ORDEREMAILDIR) ~ JR.s('orderCustomerEmailView.xsl'));
        $!jf_ORDERMANAGEREMAILVIEWXSL = (JR.s($!jf_ORDEREMAILDIR) ~ JR.s('orderManagerEmailView.xsl'));
        $!jf_EDITCUSTOMERXSL = (JR.s($!jf_USERDIR) ~ JR.s('editCustomerInputForm.xsl'));
        $!jf_ORDERHISTORYXSL = (JR.s($!jf_ORDERHISTORYDIR) ~ JR.s('orderHistory.xsl'));
        $!jf_PAYMENTVIEWXSL = (JR.s($!jf_PAYMENTDIR) ~ JR.s('paymentView.xsl'));
        $!jf_SUMMARYXSL = (JR.s($!jf_ITEMDIR) ~ JR.s('summary/summary.xsl'));
        $!jf_PAYMENTGATEWAYOPTIONSXSL = (JR.s($!jf_PAYMENTDIR) ~ JR.s('paymentGatewayOptions.xsl'));
        $!jf_MAKEPAYMENTVIEWXSL = (JR.s((JR.s($!jf_PAYMENTDIR) ~ JR.s('invoice/'))) ~ JR.s('makePayment.xsl'));
        self;
    }
    method getInstance_0() {
        $jci_BasicViewData or org::allbinary::logic::visual::transform::info::BasicViewData.jclinit;
        return $jsf_BasicViewData__instance;
    }
    method jinit_BasicViewData_0() {
        self.jinit_Object_0();
        self.initFields_BasicViewData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::BasicViewData', org::allbinary::logic::visual::transform::info::BasicViewData);

