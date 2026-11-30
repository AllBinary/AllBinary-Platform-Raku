# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemView;

class org::allbinary::business::user::commerce::inventory::item::ItemView is java::lang::Object {
    has $.jf_itemInterface is rw = Any;
    has $.jf_vector is rw = Any;

    submethod TWEAK() { $jci_ItemView or org::allbinary::business::user::commerce::inventory::item::ItemView.jclinit; }

    method jclinit() {
        return if $jci_ItemView;
        $jci_ItemView = True;
    }

    method initFields_ItemView() {
        self;
    }
    method jinit_ItemView_2($itemInterface is copy, $vector is copy) {
        self.jinit_Object_0();
        self.initFields_ItemView();
        $!jf_itemInterface = $itemInterface;
        $!jf_vector = $vector;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = $!jf_itemInterface.toHashMap_0();
        my $keySet = $hashMap.keySet_0();
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::item::ItemData').jsget_ITEM);
        my $basicItemView = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($!jf_itemInterface, $!jf_vector);
        $node.appendChild_1($basicItemView.toXmlNode_1($document));
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $nameArray = $keySet.toArray_0();
        my $size = $nameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $name = $nameArray[$index];
            my $value = $hashMap.get_1($name);
            $value = $stringUtil.getNonNull_1($value);
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
        }
        }
        my $shippingAddressNode = $document.createElement_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME);
        $shippingAddressNode.appendChild_1($!jf_itemInterface.getShippingAddress_0().toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::ItemView', org::allbinary::business::user::commerce::inventory::item::ItemView);

