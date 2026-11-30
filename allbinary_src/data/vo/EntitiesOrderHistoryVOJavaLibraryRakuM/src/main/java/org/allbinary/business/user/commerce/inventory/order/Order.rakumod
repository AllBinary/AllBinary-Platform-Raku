# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::inventory::order::OrderInterface;
need java::io::Serializable;
my $jci_Order;

class org::allbinary::business::user::commerce::inventory::order::Order is java::lang::Object does org::allbinary::business::user::commerce::inventory::order::OrderInterface does java::io::Serializable {
    has $.jf_basket is rw = Any;
    has $.jf_paymentMethod is rw = Any;
    has $.jf_shippingType is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_special is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_userComment is rw = Any;
    has $.jf_userCancelComment is rw = Any;
    has $.jf_storeComment is rw = Any;
    has $.jf_storeCancelComment is rw = Any;

    submethod TWEAK() { $jci_Order or org::allbinary::business::user::commerce::inventory::order::Order.jclinit; }

    method jclinit() {
        return if $jci_Order;
        $jci_Order = True;
    }

    method initFields_Order() {
        self;
    }
    method jinit_Order_1($basket is copy) {
        self.jinit_Object_0();
        self.initFields_Order();
        $!jf_basket = $basket;
        $!jf_id = Any;
        $!jf_shippingType = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_Order_6($storeName is copy, $basket is copy, $id is copy, $shippingType is copy, $special is copy, $paymentMethod is copy) {
        self.jinit_Object_0();
        self.initFields_Order();
        $!jf_storeName = $storeName;
        $!jf_basket = $basket;
        $!jf_id = $id;
        $!jf_shippingType = $shippingType;
        $!jf_special = $special;
        $!jf_paymentMethod = $paymentMethod;
        self;
    }
    method isIdValid_0() {
        if (((((!(self.getId_0()).defined) || (self.getId_0().compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) == 0)) || (self.getId_0().length_0() > JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_MAXIDLEN)) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1(self.getId_0())))) {
            return False;
        }
        return True;
    }
    method isValid_0() {
        return True;
    }
    method getIdValidationInfo_0() {
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if (((((!(self.getId_0()).defined) || (self.getId_0().compareTo_1($EMPTY_STRING) == 0)) || (self.getId_0().length_0() > JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_MAXIDLEN)) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1(self.getId_0())))) {
            return (JR.s((JR.s('Please enter a valid order Id < ') ~ JR.str(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_MAXIDLEN))) ~ JR.s(' digits in length.<br>'));
        }
        return $EMPTY_STRING;
    }
    method setShippingMethod_1($shippingType is copy) {
        $!jf_shippingType = $shippingType;
    }
    method setPaymentMethod_1($value is copy) {
        $!jf_paymentMethod = $value;
    }
    method setSpecial_1($special is copy) {
        $!jf_special = $special;
    }
    method setId_1($value is copy) {
        $!jf_id = $value;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method setUserComments_1($value is copy) {
        $!jf_userComment = $value;
    }
    method setUserCancelComments_1($value is copy) {
        $!jf_userCancelComment = $value;
    }
    method setStoreComments_1($value is copy) {
        $!jf_storeComment = $value;
    }
    method setStoreCancelComments_1($value is copy) {
        $!jf_storeCancelComment = $value;
    }
    method getBasket_0() {
        return $!jf_basket;
    }
    method getShippingMethod_0() {
        return $!jf_shippingType;
    }
    method getPaymentMethod_0() {
        return $!jf_paymentMethod;
    }
    method getSpecial_0() {
        return $!jf_special;
    }
    method getId_0() {
        return $!jf_id;
    }
    method getStoreName_0() {
        return $!jf_storeName;
    }
    method getUserComments_0() {
        return $!jf_userComment;
    }
    method getUserCancelComments_0() {
        return $!jf_userCancelComment;
    }
    method getStoreComments_0() {
        return $!jf_storeComment;
    }
    method getStoreCancelComments_0() {
        return $!jf_storeCancelComment;
    }
    method reviewOrder_1($paymentMethod is copy) {
        return 'Create your own Order.reviewOrder';
    }
    method viewOrder_1($paymentMethod is copy) {
        return 'Create your own Order.viewOrder';
    }
    method emailOrder_3($userName is copy, $paymentMethod is copy, $storeFrontInterface is copy) {
        return 'Create your own Order.emailOrder';
    }
    method toHashMapOrder_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD, $!jf_paymentMethod);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME, $!jf_shippingType);
        $hashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_SPECIAL, $!jf_special);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $!jf_id);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCOMMENT, $!jf_userComment);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCANCELCOMMENT, $!jf_userCancelComment);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECOMMENT, $!jf_storeComment);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECANCELCOMMENT, $!jf_storeCancelComment);
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMapOrder_0();
        my $keySet = $hashMap.keySet_0();
        my $keyArray = $keySet.toArray_0();
        my $size = $keyArray.elems;
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ORDER);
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
}


JR.register('org::allbinary::business::user::commerce::inventory::order::Order', org::allbinary::business::user::commerce::inventory::order::Order);

