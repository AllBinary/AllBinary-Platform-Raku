# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.group
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGroupItemData;
my $jsf_BasicGroupItemData__ITEM_ONE = 'BASICGROUPITEM_ONE';
my $jsf_BasicGroupItemData__ITEM_TWO = 'BASICGROUPITEM_TWO';
my $jsf_BasicGroupItemData__ITEM_THREE = 'BASICGROUPITEM_THREE';
my $jsf_BasicGroupItemData__ITEM_FOUR = 'BASICGROUPITEM_FOUR';
my $jsf_BasicGroupItemData__ITEM_FIVE = 'BASICGROUPITEM_FIVE';
my $jsf_BasicGroupItemData__ITEM_SIX = 'BASICGROUPITEM_SIX';
my $jsf_BasicGroupItemData__ITEM_SEVEN = 'BASICGROUPITEM_SEVEN';
my $jsf_BasicGroupItemData__ITEM_EIGHT = 'BASICGROUPITEM_EIGHT';
my $jsf_BasicGroupItemData__ITEM_NINE = 'BASICGROUPITEM_NINE';
my $jsf_BasicGroupItemData__ITEM_TEN = 'BASICGROUPITEM_TEN';

class org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData is java::lang::Object {

    submethod TWEAK() { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemData;
        $jci_BasicGroupItemData = True;
    }
    method jsget_ITEM_ONE() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_ONE }
    method jsget_ITEM_TWO() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_TWO }
    method jsget_ITEM_THREE() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_THREE }
    method jsget_ITEM_FOUR() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_FOUR }
    method jsget_ITEM_FIVE() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_FIVE }
    method jsget_ITEM_SIX() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_SIX }
    method jsget_ITEM_SEVEN() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_SEVEN }
    method jsget_ITEM_EIGHT() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_EIGHT }
    method jsget_ITEM_NINE() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_NINE }
    method jsget_ITEM_TEN() is rw { $jci_BasicGroupItemData or org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData.jclinit; $jsf_BasicGroupItemData__ITEM_TEN }

    method initFields_BasicGroupItemData() {
        self;
    }

    method jinit_BasicGroupItemData_0() {
        self.jinit_Object_0();
        self.initFields_BasicGroupItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData);

