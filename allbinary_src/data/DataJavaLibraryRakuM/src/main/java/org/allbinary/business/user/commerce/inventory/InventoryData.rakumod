# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryData;
my $jsf_InventoryData__INVENTORY = 'INVENTORY';

class org::allbinary::business::user::commerce::inventory::InventoryData is java::lang::Object {

    submethod TWEAK() { $jci_InventoryData or org::allbinary::business::user::commerce::inventory::InventoryData.jclinit; }

    method jclinit() {
        return if $jci_InventoryData;
        $jci_InventoryData = True;
    }
    method jsget_INVENTORY() is rw { $jci_InventoryData or org::allbinary::business::user::commerce::inventory::InventoryData.jclinit; $jsf_InventoryData__INVENTORY }

    method initFields_InventoryData() {
        self;
    }

    method jinit_InventoryData_0() {
        self.jinit_Object_0();
        self.initFields_InventoryData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::InventoryData', org::allbinary::business::user::commerce::inventory::InventoryData);

