# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.ship
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_ShipOrderStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_ShipOrderStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_ShipOrderStoreAdminUserFactory;
        $jci_ShipOrderStoreAdminUserFactory = True;
    }

    method initFields_ShipOrderStoreAdminUserFactory() {
        self;
    }
    method jinit_ShipOrderStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShipOrderStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUser').new.jinit_ShipOrderStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUser').new.jinit_ShipOrderStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory);

