# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemInfo;

class org::allbinary::business::user::commerce::inventory::item::ItemInfo is java::lang::Object {
    has $.jf_type is rw = Any;
    has $.jf_view is rw = Any;
    has $.jf_data is rw = Any;
    has $.jf_creationDate is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_ItemInfo or org::allbinary::business::user::commerce::inventory::item::ItemInfo.jclinit; }

    method jclinit() {
        return if $jci_ItemInfo;
        $jci_ItemInfo = True;
    }

    method initFields_ItemInfo() {
        self;
    }
    method jinit_ItemInfo_0() {
        self.jinit_Object_0();
        self.initFields_ItemInfo();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::ItemInfo', org::allbinary::business::user::commerce::inventory::item::ItemInfo);

