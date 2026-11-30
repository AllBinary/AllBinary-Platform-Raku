# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.ship
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_ShipOrderStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_ShipOrderStoreAdminUser or org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_ShipOrderStoreAdminUser;
        $jci_ShipOrderStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_ShipOrderStoreAdminUser() {
        self;
    }
    method jinit_ShipOrderStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_ShipOrderStoreAdminUser();
        self;
    }
    method jinit_ShipOrderStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_ShipOrderStoreAdminUser();
        self;
    }
    method validateSession_1($weblisketSession is copy) {
        self.org::allbinary::business::user::modules::User::validateSession_1($weblisketSession);
        self.updateSession_1($weblisketSession);
    }
    method updateSession_1($weblisketSession is copy) {
        $weblisketSession.setStoreName_1(self.getPermissions_0());
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUser', org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUser);

