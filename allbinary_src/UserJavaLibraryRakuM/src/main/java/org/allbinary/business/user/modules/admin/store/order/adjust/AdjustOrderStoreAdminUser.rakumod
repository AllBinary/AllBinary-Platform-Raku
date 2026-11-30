# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.adjust
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_AdjustOrderStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_AdjustOrderStoreAdminUser or org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_AdjustOrderStoreAdminUser;
        $jci_AdjustOrderStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_AdjustOrderStoreAdminUser() {
        self;
    }
    method jinit_AdjustOrderStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_AdjustOrderStoreAdminUser();
        self;
    }
    method jinit_AdjustOrderStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_AdjustOrderStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUser', org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUser);

