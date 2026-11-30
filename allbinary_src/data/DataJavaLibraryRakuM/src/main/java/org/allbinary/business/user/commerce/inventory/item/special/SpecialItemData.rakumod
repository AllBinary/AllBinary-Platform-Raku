# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.special
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpecialItemData;
my $jsf_SpecialItemData__START_TIME = 'SPECIALITEM_START_TIME';
my $jsf_SpecialItemData__END_TIME = 'SPECIALITEM_END_TIME';

class org::allbinary::business::user::commerce::inventory::item::special::SpecialItemData is java::lang::Object {

    submethod TWEAK() { $jci_SpecialItemData or org::allbinary::business::user::commerce::inventory::item::special::SpecialItemData.jclinit; }

    method jclinit() {
        return if $jci_SpecialItemData;
        $jci_SpecialItemData = True;
    }
    method jsget_START_TIME() is rw { $jci_SpecialItemData or org::allbinary::business::user::commerce::inventory::item::special::SpecialItemData.jclinit; $jsf_SpecialItemData__START_TIME }
    method jsget_END_TIME() is rw { $jci_SpecialItemData or org::allbinary::business::user::commerce::inventory::item::special::SpecialItemData.jclinit; $jsf_SpecialItemData__END_TIME }

    method initFields_SpecialItemData() {
        self;
    }

    method jinit_SpecialItemData_0() {
        self.jinit_Object_0();
        self.initFields_SpecialItemData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::special::SpecialItemData', org::allbinary::business::user::commerce::inventory::item::special::SpecialItemData);

