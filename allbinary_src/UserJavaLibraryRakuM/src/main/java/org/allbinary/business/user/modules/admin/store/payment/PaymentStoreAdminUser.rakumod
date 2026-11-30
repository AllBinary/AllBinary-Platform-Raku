# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.payment
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_PaymentStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_PaymentStoreAdminUser or org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_PaymentStoreAdminUser;
        $jci_PaymentStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_PaymentStoreAdminUser() {
        self;
    }
    method jinit_PaymentStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_PaymentStoreAdminUser();
        self;
    }
    method jinit_PaymentStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_PaymentStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUser', org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUser);

