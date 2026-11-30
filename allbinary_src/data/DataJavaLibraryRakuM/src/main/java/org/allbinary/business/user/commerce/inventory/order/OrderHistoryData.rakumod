# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderHistoryData;
my $jsf_OrderHistoryData__MAXIDLEN = 19;
my $jsf_OrderHistoryData__DATEDELTA = 'DATE_DELTA';
my $jsf_OrderHistoryData__DATETYPE = 'DATE_TYPE';
my $jsf_OrderHistoryData__TYPELONG = 'TYPE_LONG';
my $jsf_OrderHistoryData__TYPECAESAR = 'TYPE_CAESAR';
my $jsf_OrderHistoryData__TODATE = 'TO_DATE';
my $jsf_OrderHistoryData__FROMHOUR = 'FROM_HOUR';
my $jsf_OrderHistoryData__FROMDAY = 'FROM_DAY';
my $jsf_OrderHistoryData__FROMMONTH = 'FROM_MONTH';
my $jsf_OrderHistoryData__FROMYEAR = 'FROM_YEAR';
my $jsf_OrderHistoryData__TOHOUR = 'TO_HOUR';
my $jsf_OrderHistoryData__TODAY = 'TO_DAY';
my $jsf_OrderHistoryData__TOMONTH = 'TO_MONTH';
my $jsf_OrderHistoryData__TOYEAR = 'TO_YEAR';
my $jsf_OrderHistoryData__ORDERHISTORY = 'ORDERHISTORY';
my $jsf_OrderHistoryData__SHIPPEDDATE = 'ORDERHISTORY_SHIPPED_DATE';
my $jsf_OrderHistoryData__ORDERDATE = 'ORDERHISTORY_ORDER_DATE';
my $jsf_OrderHistoryData__TRANSDATE = 'ORDERHISTORY_TRANS_DATE';
my $jsf_OrderHistoryData__CANCELDATE = 'ORDERHISTORY_CANCEL_DATE';
my $jsf_OrderHistoryData__SHIPPEDDATEFORMATTED = 'ORDERHISTORY_SHIPPED_DATE_FORMATTED';
my $jsf_OrderHistoryData__ORDERDATEFORMATTED = 'ORDERHISTORY_ORDER_DATE_FORMATTED';
my $jsf_OrderHistoryData__TRANSDATEFORMATTED = 'ORDERHISTORY_TRANS_DATE_FORMATTED';
my $jsf_OrderHistoryData__CANCELDATEFORMATTED = 'ORDERHISTORY_CANCEL_DATE_FORMATTED';
my $jsf_OrderHistoryData__SUBTOTAL = 'ORDERHISTORY_SUB_TOTAL';
my $jsf_OrderHistoryData__SHIPPINGCOST = 'ORDERHISTORY_SHIPPING_COST';
my $jsf_OrderHistoryData__TAX = 'ORDERHISTORY_TAX';
my $jsf_OrderHistoryData__TOTAL = 'ORDERHISTORY_TOTAL';
my $jsf_OrderHistoryData__CANCELINFO = 'ORDERHISTORY_CANCEL_INFO';
my $jsf_OrderHistoryData__CANCELTYPE = 'ORDERHISTORY_CANCEL_TYPE';
my $jsf_OrderHistoryData__STATUS = 'ORDERHISTORY_STATUS';
my $jsf_OrderHistoryData__PREPROCESSINGNAME = 'PREPROCESSING';
my $jsf_OrderHistoryData__PROCESSINGNAME = 'PROCESSING';
my $jsf_OrderHistoryData__CANCELLEDNAME = 'CANCELLED';
my $jsf_OrderHistoryData__PARTIALLYSHIPPEDNAME = 'PARTIALLYSHIPPED';
my $jsf_OrderHistoryData__SHIPPEDNAME = 'SHIPPED';
my $jsf_OrderHistoryData__PREPROCESSING = 'Order Preprocessing';
my $jsf_OrderHistoryData__PROCESSING = 'Order Processing';
my $jsf_OrderHistoryData__CANCELLED = 'Order Cancelled';
my $jsf_OrderHistoryData__PARTIALLYSHIPPED = 'Order Partially Shipped';
my $jsf_OrderHistoryData__SHIPPED = 'Order Shipped';
my $jsf_OrderHistoryData__SETSTATUS = 'Set Status';

class org::allbinary::business::user::commerce::inventory::order::OrderHistoryData is java::lang::Object {

    submethod TWEAK() { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryData;
        $jci_OrderHistoryData = True;
    }
    method jsget_MAXIDLEN() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__MAXIDLEN }
    method jsget_DATEDELTA() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__DATEDELTA }
    method jsget_DATETYPE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__DATETYPE }
    method jsget_TYPELONG() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TYPELONG }
    method jsget_TYPECAESAR() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TYPECAESAR }
    method jsget_TODATE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TODATE }
    method jsget_FROMHOUR() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__FROMHOUR }
    method jsget_FROMDAY() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__FROMDAY }
    method jsget_FROMMONTH() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__FROMMONTH }
    method jsget_FROMYEAR() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__FROMYEAR }
    method jsget_TOHOUR() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TOHOUR }
    method jsget_TODAY() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TODAY }
    method jsget_TOMONTH() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TOMONTH }
    method jsget_TOYEAR() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TOYEAR }
    method jsget_ORDERHISTORY() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__ORDERHISTORY }
    method jsget_SHIPPEDDATE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SHIPPEDDATE }
    method jsget_ORDERDATE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__ORDERDATE }
    method jsget_TRANSDATE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TRANSDATE }
    method jsget_CANCELDATE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__CANCELDATE }
    method jsget_SHIPPEDDATEFORMATTED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SHIPPEDDATEFORMATTED }
    method jsget_ORDERDATEFORMATTED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__ORDERDATEFORMATTED }
    method jsget_TRANSDATEFORMATTED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TRANSDATEFORMATTED }
    method jsget_CANCELDATEFORMATTED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__CANCELDATEFORMATTED }
    method jsget_SUBTOTAL() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SUBTOTAL }
    method jsget_SHIPPINGCOST() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SHIPPINGCOST }
    method jsget_TAX() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TAX }
    method jsget_TOTAL() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__TOTAL }
    method jsget_CANCELINFO() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__CANCELINFO }
    method jsget_CANCELTYPE() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__CANCELTYPE }
    method jsget_STATUS() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__STATUS }
    method jsget_PREPROCESSINGNAME() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__PREPROCESSINGNAME }
    method jsget_PROCESSINGNAME() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__PROCESSINGNAME }
    method jsget_CANCELLEDNAME() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__CANCELLEDNAME }
    method jsget_PARTIALLYSHIPPEDNAME() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__PARTIALLYSHIPPEDNAME }
    method jsget_SHIPPEDNAME() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SHIPPEDNAME }
    method jsget_PREPROCESSING() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__PREPROCESSING }
    method jsget_PROCESSING() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__PROCESSING }
    method jsget_CANCELLED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__CANCELLED }
    method jsget_PARTIALLYSHIPPED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__PARTIALLYSHIPPED }
    method jsget_SHIPPED() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SHIPPED }
    method jsget_SETSTATUS() is rw { $jci_OrderHistoryData or org::allbinary::business::user::commerce::inventory::order::OrderHistoryData.jclinit; $jsf_OrderHistoryData__SETSTATUS }

    method initFields_OrderHistoryData() {
        self;
    }

    method jinit_OrderHistoryData_0() {
        self.jinit_Object_0();
        self.initFields_OrderHistoryData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', org::allbinary::business::user::commerce::inventory::order::OrderHistoryData);

