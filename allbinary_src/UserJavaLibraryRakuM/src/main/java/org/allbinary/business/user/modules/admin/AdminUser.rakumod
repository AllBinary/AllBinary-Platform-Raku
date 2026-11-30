# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_AdminUser;

class org::allbinary::business::user::modules::admin::AdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_AdminUser or org::allbinary::business::user::modules::admin::AdminUser.jclinit; }

    method jclinit() {
        return if $jci_AdminUser;
        $jci_AdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_AdminUser() {
        self;
    }
    method jinit_AdminUser_0() {
        self.jinit_User_0();
        self.initFields_AdminUser();
        self;
    }
    method jinit_AdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_AdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::AdminUser', org::allbinary::business::user::modules::admin::AdminUser);

