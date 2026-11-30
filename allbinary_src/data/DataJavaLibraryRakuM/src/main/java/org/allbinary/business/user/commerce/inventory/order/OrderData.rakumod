# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderData;
my $jsf_OrderData__ORDERS = 'ORDERS';
my $jsf_OrderData__ORDER = 'ORDER';
my $jsf_OrderData__ID = 'ORDER_ID';
my $jsf_OrderData__CUSTOMERCOMMENT = 'ORDER_CUSTOMER_COMMENT';
my $jsf_OrderData__CUSTOMERCANCELCOMMENT = 'ORDER_CUSTOMER_CANCEL_COMMENT';
my $jsf_OrderData__STORECOMMENT = 'ORDER_STORE_COMMENT';
my $jsf_OrderData__STORECANCELCOMMENT = 'ORDER_STORE_CANCEL_COMMENT';

class org::allbinary::business::user::commerce::inventory::order::OrderData is java::lang::Object {

    submethod TWEAK() { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; }

    method jclinit() {
        return if $jci_OrderData;
        $jci_OrderData = True;
    }
    method jsget_ORDERS() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__ORDERS }
    method jsget_ORDER() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__ORDER }
    method jsget_ID() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__ID }
    method jsget_CUSTOMERCOMMENT() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__CUSTOMERCOMMENT }
    method jsget_CUSTOMERCANCELCOMMENT() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__CUSTOMERCANCELCOMMENT }
    method jsget_STORECOMMENT() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__STORECOMMENT }
    method jsget_STORECANCELCOMMENT() is rw { $jci_OrderData or org::allbinary::business::user::commerce::inventory::order::OrderData.jclinit; $jsf_OrderData__STORECANCELCOMMENT }

    method initFields_OrderData() {
        self;
    }

    method jinit_OrderData_0() {
        self.jinit_Object_0();
        self.initFields_OrderData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::order::OrderData', org::allbinary::business::user::commerce::inventory::order::OrderData);

