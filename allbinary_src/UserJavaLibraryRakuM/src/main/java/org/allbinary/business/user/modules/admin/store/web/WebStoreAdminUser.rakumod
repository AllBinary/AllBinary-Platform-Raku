# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_WebStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_WebStoreAdminUser or org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_WebStoreAdminUser;
        $jci_WebStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_WebStoreAdminUser() {
        self;
    }
    method jinit_WebStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_WebStoreAdminUser();
        self;
    }
    method jinit_WebStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_WebStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUser', org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUser);

