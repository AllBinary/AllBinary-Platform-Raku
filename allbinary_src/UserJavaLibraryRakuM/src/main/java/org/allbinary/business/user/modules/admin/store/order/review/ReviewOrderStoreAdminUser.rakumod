# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.review
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_ReviewOrderStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_ReviewOrderStoreAdminUser or org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_ReviewOrderStoreAdminUser;
        $jci_ReviewOrderStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_ReviewOrderStoreAdminUser() {
        self;
    }
    method jinit_ReviewOrderStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_ReviewOrderStoreAdminUser();
        self;
    }
    method jinit_ReviewOrderStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_ReviewOrderStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUser', org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUser);

