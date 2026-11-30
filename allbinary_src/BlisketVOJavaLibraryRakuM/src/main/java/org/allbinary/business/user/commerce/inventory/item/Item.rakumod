# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::inventory::item::BasicItem;
need org::allbinary::business::user::commerce::inventory::item::OrderItemInterface;
my $jci_Item;

class org::allbinary::business::user::commerce::inventory::item::Item is org::allbinary::business::user::commerce::inventory::item::BasicItem does org::allbinary::business::user::commerce::inventory::item::OrderItemInterface {
    has $.jf_group is rw = Any;
    has $.jf_tax is rw = Any;
    has $.jf_shippingType is rw = Any;
    has $.jf_shippingCost is rw = Any;
    has $.jf_shippedDate is rw = Any;
    has $.jf_shippingAddress is rw = Any;
    has $.jf_special is rw = Any;

    submethod TWEAK() { $jci_Item or org::allbinary::business::user::commerce::inventory::item::Item.jclinit; }

    method jclinit() {
        return if $jci_Item;
        $jci_Item = True;
        org::allbinary::business::user::commerce::inventory::item::BasicItem.jclinit;
    }

    method initFields_Item() {
        self;
    }
    method jinit_Item_1($itemHashMap is copy) {
        self.jinit_BasicItem_1($itemHashMap);
        self.initFields_Item();
        self.setData_1($itemHashMap);
        self;
    }
    method jinit_Item_0() {
        self.jinit_BasicItem_0();
        self.initFields_Item();
        my $EMPTY = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_group = $EMPTY;
        $!jf_tax = $EMPTY;
        $!jf_shippingType = $EMPTY;
        $!jf_shippingCost = $EMPTY;
        $!jf_shippingAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_0();
        self;
    }
    method setData_1($itemHashMap is copy) {
        $!jf_group = $itemHashMap.get_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP);
        $!jf_tax = $itemHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX);
        $!jf_shippingType = $itemHashMap.get_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
        $!jf_shippingCost = $itemHashMap.get_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_COST);
        $!jf_shippedDate = $itemHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE);
        $itemHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME, $itemHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_NAME));
        $itemHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STREET, $itemHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STREET));
        $itemHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CITY, $itemHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CITY));
        $itemHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE, $itemHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STATE));
        $itemHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CODE, $itemHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CODE));
        $itemHashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_COUNTRY, $itemHashMap.get_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_COUNTRY));
        $!jf_shippingAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($itemHashMap);
    }
    method setGroup_1($value is copy) {
        $!jf_group = $value;
    }
    method setTax_1($value is copy) {
        $!jf_tax = $value;
    }
    method setShippingType_1($value is copy) {
        $!jf_shippingType = $value;
    }
    method setShippingCost_1($value is copy) {
        $!jf_shippingCost = $value;
    }
    method setShippingAddress_1($value is copy) {
        $!jf_shippingAddress = $value;
    }
    method setSpecial_1($value is copy) {
        $!jf_special = $value;
    }
    method getGroup_0() {
        return $!jf_group;
    }
    method getTax_0() {
        return $!jf_tax;
    }
    method getShippingType_0() {
        return $!jf_shippingType;
    }
    method getShippingCost_0() {
        return $!jf_shippingCost;
    }
    method getShippingAddress_0() {
        return $!jf_shippingAddress;
    }
    method getSpecial_0() {
        return $!jf_special;
    }
    method toHashMap_0() {
        my $hashMap = self.org::allbinary::business::user::commerce::inventory::item::BasicItem::toHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP, $!jf_group);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX, $!jf_tax);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME, $!jf_shippingType);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_COST, $!jf_shippingCost);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE, $!jf_shippedDate);
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_SPECIAL, $!jf_special);
        return $hashMap;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::Item', org::allbinary::business::user::commerce::inventory::item::Item);

