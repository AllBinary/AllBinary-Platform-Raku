# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.wizard
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_WizardWebStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_WizardWebStoreAdminUser or org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_WizardWebStoreAdminUser;
        $jci_WizardWebStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_WizardWebStoreAdminUser() {
        self;
    }
    method jinit_WizardWebStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_WizardWebStoreAdminUser();
        self;
    }
    method jinit_WizardWebStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_WizardWebStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUser', org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUser);

