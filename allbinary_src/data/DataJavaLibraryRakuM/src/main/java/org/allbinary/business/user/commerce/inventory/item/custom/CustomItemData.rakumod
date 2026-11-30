# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.custom
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomItemData;
my $jsf_CustomItemData__PACKAGE = 'CUSTOMITEM_PACKAGE';

class org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData is java::lang::Object {

    submethod TWEAK() { $jci_CustomItemData or org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData.jclinit; }

    method jclinit() {
        return if $jci_CustomItemData;
        $jci_CustomItemData = True;
    }
    method jsget_PACKAGE() is rw { $jci_CustomItemData or org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData.jclinit; $jsf_CustomItemData__PACKAGE }

    method initFields_CustomItemData() {
        self;
    }

    method jinit_CustomItemData_0() {
        self.jinit_Object_0();
        self.initFields_CustomItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData', org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData);

