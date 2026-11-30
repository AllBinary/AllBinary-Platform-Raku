# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.customer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_CustomerStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_CustomerStoreAdminUser or org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_CustomerStoreAdminUser;
        $jci_CustomerStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_CustomerStoreAdminUser() {
        self;
    }
    method jinit_CustomerStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_CustomerStoreAdminUser();
        self;
    }
    method jinit_CustomerStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_CustomerStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUser', org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUser);

