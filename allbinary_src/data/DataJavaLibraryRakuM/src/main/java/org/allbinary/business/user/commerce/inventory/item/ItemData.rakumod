# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemData;
my $jsf_ItemData__ITEM = 'ITEM';

class org::allbinary::business::user::commerce::inventory::item::ItemData is java::lang::Object {

    submethod TWEAK() { $jci_ItemData or org::allbinary::business::user::commerce::inventory::item::ItemData.jclinit; }

    method jclinit() {
        return if $jci_ItemData;
        $jci_ItemData = True;
    }
    method jsget_ITEM() is rw { $jci_ItemData or org::allbinary::business::user::commerce::inventory::item::ItemData.jclinit; $jsf_ItemData__ITEM }

    method initFields_ItemData() {
        self;
    }

    method jinit_ItemData_0() {
        self.jinit_Object_0();
        self.initFields_ItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::ItemData', org::allbinary::business::user::commerce::inventory::item::ItemData);

