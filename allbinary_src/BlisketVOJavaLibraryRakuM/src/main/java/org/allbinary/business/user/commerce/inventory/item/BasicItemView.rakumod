# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_BasicItemView;

class org::allbinary::business::user::commerce::inventory::item::BasicItemView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_itemInterface is rw = Any;
    has $.jf_vector is rw = Any;

    submethod TWEAK() { $jci_BasicItemView or org::allbinary::business::user::commerce::inventory::item::BasicItemView.jclinit; }

    method jclinit() {
        return if $jci_BasicItemView;
        $jci_BasicItemView = True;
    }

    method initFields_BasicItemView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_BasicItemView_2($itemInterface is copy, $vector is copy) {
        self.jinit_Object_0();
        self.initFields_BasicItemView();
        $!jf_itemInterface = $itemInterface;
        $!jf_vector = $vector;
        self;
    }
    method toXmlNode_1($document is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'toXmlNode');
        }
        my $hashMap = $!jf_itemInterface.toHashMap_0();
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $hashMap.put_2($!jf_basicItemData.jf_IMAGE, $EMPTY_STRING);
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $keySet = $hashMap.keySet_0();
        my $node = $document.createElement_1($!jf_basicItemData.jf_ITEM);
        my $nameArray = $keySet.toArray_0();
        my $size2 = $nameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            my $name = $nameArray[$index];
            my $value = $hashMap.get_1($name);
            $value = $stringUtil.getNonNull_1($value);
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
        }
        }
        my $totalNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $!jf_basicItemData.jf_TOTAL, $!jf_itemInterface.getTotal_0().toString_0());
        $node.appendChild_1($totalNode);
        my $size = $!jf_vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $domNodeInterface = $!jf_vector.get_1($index);
            my $customNode = $domNodeInterface.toXmlNode_1($document);
            $node.appendChild_1($customNode);
        }
        }
        return $node;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method view_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::BasicItemView', org::allbinary::business::user::commerce::inventory::item::BasicItemView);

