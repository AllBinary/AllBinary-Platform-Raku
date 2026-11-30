# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DbInitInfo;
my $jci_InventoryDbInitInfo;
my $jsf_InventoryDbInitInfo__INITFILE = 'inventorydbinitdata.dat';

class org::allbinary::business::init::db::InventoryDbInitInfo is org::allbinary::business::init::db::DbInitInfo {

    submethod TWEAK() { $jci_InventoryDbInitInfo or org::allbinary::business::init::db::InventoryDbInitInfo.jclinit; }

    method jclinit() {
        return if $jci_InventoryDbInitInfo;
        $jci_InventoryDbInitInfo = True;
        org::allbinary::business::init::db::DbInitInfo.jclinit;
    }
    method jsget_INITFILE() is rw { $jci_InventoryDbInitInfo or org::allbinary::business::init::db::InventoryDbInitInfo.jclinit; $jsf_InventoryDbInitInfo__INITFILE }

    method initFields_InventoryDbInitInfo() {
        self;
    }
    method jinit_InventoryDbInitInfo_0() {
        self.jinit_DbInitInfo_2($jsf_InventoryDbInitInfo__INITFILE, True);
        self.initFields_InventoryDbInitInfo();
        self;
    }
    method jinit_InventoryDbInitInfo_1($read is copy) {
        self.jinit_DbInitInfo_2($jsf_InventoryDbInitInfo__INITFILE, $read);
        self.initFields_InventoryDbInitInfo();
        self;
    }
}


JR.register('org::allbinary::business::init::db::InventoryDbInitInfo', org::allbinary::business::init::db::InventoryDbInitInfo);

