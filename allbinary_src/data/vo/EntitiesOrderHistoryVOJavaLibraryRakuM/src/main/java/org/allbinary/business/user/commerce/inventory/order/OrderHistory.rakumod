# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::inventory::order::Order;
need org::allbinary::business::user::commerce::inventory::order::OrderHistoryInterface;
my $jci_OrderHistory;

class org::allbinary::business::user::commerce::inventory::order::OrderHistory is org::allbinary::business::user::commerce::inventory::order::Order does org::allbinary::business::user::commerce::inventory::order::OrderHistoryInterface {
    has $.jf_userName is rw = Any;
    has $.jf_shippingAddress is rw = Any;
    has $.jf_billingAddress is rw = Any;
    has $.jf_payment is rw = Any;
    has $.jf_shipDate is rw = Any;
    has $.jf_orderDate is rw = Any;
    has $.jf_transDate is rw = Any;
    has $.jf_cancelDate is rw = Any;
    has $.jf_status is rw = Any;
    has $.jf_subTotal is rw = Any;
    has $.jf_shippingCost is rw = Any;
    has $.jf_taxes is rw = Any;
    has $.jf_total is rw = Any;

    submethod TWEAK() { $jci_OrderHistory or org::allbinary::business::user::commerce::inventory::order::OrderHistory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistory;
        $jci_OrderHistory = True;
        org::allbinary::business::user::commerce::inventory::order::Order.jclinit;
    }

    method initFields_OrderHistory() {
        self;
    }
    method jinit_OrderHistory_1($basketInterface is copy) {
        self.jinit_Order_1($basketInterface);
        self.initFields_OrderHistory();
        self;
    }
    multi method jinit_OrderHistory_2($basketInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketInterface')) }, $orderHistory is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory')) }) {
        self.jinit_Order_6($orderHistory.getStoreName_0(), $basketInterface, $orderHistory.getId_0(), $orderHistory.getShippingMethod_0(), $orderHistory.getSpecial_0(), $orderHistory.getPaymentMethod_0());
        self.initFields_OrderHistory();
        $!jf_userName = $orderHistory.getUserName_0();
        $!jf_shippingAddress = $orderHistory.getShippingAddress_0();
        $!jf_billingAddress = $orderHistory.getBillingAddress_0();
        $!jf_payment = $orderHistory.getPaymentInfo_0();
        $!jf_shipDate = $orderHistory.getShipDate_0();
        $!jf_orderDate = $orderHistory.getOrderDate_0();
        $!jf_transDate = $orderHistory.getTransDate_0();
        $!jf_cancelDate = $orderHistory.getCancelDate_0();
        $!jf_status = $orderHistory.getStatus_0();
        $!jf_subTotal = $orderHistory.getSubTotal_0();
        $!jf_shippingCost = $orderHistory.getShippingCost_0();
        $!jf_taxes = $orderHistory.getTaxes_0();
        $!jf_total = $orderHistory.getTotal_0();
        self.org::allbinary::business::user::commerce::inventory::order::Order::setUserComments_1($orderHistory.getUserComments_0());
        self.org::allbinary::business::user::commerce::inventory::order::Order::setUserCancelComments_1($orderHistory.getUserCancelComments_0());
        self.org::allbinary::business::user::commerce::inventory::order::Order::setStoreComments_1($orderHistory.getStoreComments_0());
        self.org::allbinary::business::user::commerce::inventory::order::Order::setStoreCancelComments_1($orderHistory.getStoreCancelComments_0());
        self;
    }
    multi method jinit_OrderHistory_2($basketInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketInterface')) }, $orderHistoryHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Order_6($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME), $basketInterface, $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_SPECIAL), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD));
        self.initFields_OrderHistory();
        $!jf_shippingAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_6($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_NAME), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STREET), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CITY), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STATE), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CODE), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_COUNTRY));
        $!jf_billingAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_6($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_NAME), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STREET), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CITY), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STATE), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CODE), $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_COUNTRY));
        $!jf_payment = JR.c('org::allbinary::business::user::commerce::money::payment::Payment').new.jinit_Payment_1($orderHistoryHashMap);
        $!jf_userName = $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $!jf_orderDate = $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE);
        $!jf_shipDate = $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE);
        $!jf_transDate = $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE);
        $!jf_cancelDate = $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE);
        $!jf_status = $orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
        $!jf_subTotal = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SUBTOTAL));
        $!jf_total = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOTAL));
        $!jf_shippingCost = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPINGCOST));
        $!jf_taxes = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX));
        self.org::allbinary::business::user::commerce::inventory::order::Order::setUserComments_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCOMMENT));
        self.org::allbinary::business::user::commerce::inventory::order::Order::setUserCancelComments_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCANCELCOMMENT));
        self.org::allbinary::business::user::commerce::inventory::order::Order::setStoreComments_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECOMMENT));
        self.org::allbinary::business::user::commerce::inventory::order::Order::setStoreCancelComments_1($orderHistoryHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECANCELCOMMENT));
        self;
    }
    method setUserName_1($value is copy) {
        $!jf_userName = $value;
    }
    method setDefaultShippingAddress_1($shippingAddress is copy) {
        $!jf_shippingAddress = $shippingAddress;
    }
    method setBillingAddress_1($billingAddress is copy) {
        $!jf_billingAddress = $billingAddress;
    }
    method setPaymentInfo_1($payment is copy) {
        $!jf_payment = $payment;
    }
    method setShipDate_1($value is copy) {
        $!jf_shipDate = $value;
    }
    method setOrderDate_1($value is copy) {
        $!jf_orderDate = $value;
    }
    method setTransDate_1($value is copy) {
        $!jf_transDate = $value;
    }
    method setCancelDate_1($value is copy) {
        $!jf_cancelDate = $value;
    }
    method setStatus_1($value is copy) {
        $!jf_status = $value;
    }
    method setSubTotal_1($value is copy) {
        $!jf_subTotal = $value;
    }
    method setShippingCost_1($value is copy) {
        $!jf_shippingCost = $value;
    }
    method setTaxes_1($value is copy) {
        $!jf_taxes = $value;
    }
    method setTotal_1($value is copy) {
        $!jf_total = $value;
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method getShippingAddress_0() {
        return $!jf_shippingAddress;
    }
    method getBillingAddress_0() {
        return $!jf_billingAddress;
    }
    method getPaymentInfo_0() {
        return $!jf_payment;
    }
    method getShipDate_0() {
        return $!jf_shipDate;
    }
    method getOrderDate_0() {
        return $!jf_orderDate;
    }
    method getTransDate_0() {
        return $!jf_transDate;
    }
    method getCancelDate_0() {
        return $!jf_cancelDate;
    }
    method getStatus_0() {
        return $!jf_status;
    }
    method getSubTotal_0() {
        return $!jf_subTotal;
    }
    method getShippingCost_0() {
        return $!jf_shippingCost;
    }
    method getTaxes_0() {
        return $!jf_taxes;
    }
    method getTotal_0() {
        return $!jf_total;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE, $!jf_orderDate);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE, $!jf_shipDate);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE, $!jf_transDate);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE, $!jf_cancelDate);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATEFORMATTED, JR.c('java::util::Date').new.jinit_Date_1($!jf_orderDate.longValue_0()).toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATEFORMATTED, JR.c('java::util::Date').new.jinit_Date_1($!jf_shipDate.longValue_0()).toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATEFORMATTED, JR.c('java::util::Date').new.jinit_Date_1($!jf_transDate.longValue_0()).toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATEFORMATTED, JR.c('java::util::Date').new.jinit_Date_1($!jf_cancelDate.longValue_0()).toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $!jf_status);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SUBTOTAL, $!jf_subTotal.toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOTAL, $!jf_total.toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPINGCOST, $!jf_shippingCost.toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX, $!jf_taxes.toString_0());
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        my $keySet = $hashMap.keySet_0();
        my $keyArray = $keySet.toArray_0();
        my $size = $keyArray.elems;
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERHISTORY);
        $node.appendChild_1(self.org::allbinary::business::user::commerce::inventory::order::Order::toXmlNode_1($document));
        my $billingAddressNode = $document.createElement_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_BILLINGADDRESS);
        $billingAddressNode.appendChild_1($!jf_billingAddress.toXmlNode_1($document));
        my $shippingAddressNode = $document.createElement_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_SHIPPINGADDRESS);
        $shippingAddressNode.appendChild_1($!jf_shippingAddress.toXmlNode_1($document));
        $node.appendChild_1($billingAddressNode);
        $node.appendChild_1($shippingAddressNode);
        $node.appendChild_1($!jf_payment.toXmlNode_1($document));
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $name = $keyArray[$i];
            my $value = $hashMap.get_1($name);
            $value = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($value);
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
        }
        }
        return $node;
    }
    method getPaymentMethod_0() {
        return self.org::allbinary::business::user::commerce::inventory::order::Order::getPaymentMethod_0();
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::order::OrderHistory', org::allbinary::business::user::commerce::inventory::order::OrderHistory);

