# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_OrderStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_OrderStoreAdminUser or org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_OrderStoreAdminUser;
        $jci_OrderStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_OrderStoreAdminUser() {
        self;
    }
    method jinit_OrderStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_OrderStoreAdminUser();
        self;
    }
    method jinit_OrderStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_OrderStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUser', org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUser);

