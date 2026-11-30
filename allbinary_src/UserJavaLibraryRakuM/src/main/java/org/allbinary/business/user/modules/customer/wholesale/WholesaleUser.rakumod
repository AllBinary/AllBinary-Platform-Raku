# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.wholesale
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_WholesaleUser;

class org::allbinary::business::user::modules::customer::wholesale::WholesaleUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_WholesaleUser or org::allbinary::business::user::modules::customer::wholesale::WholesaleUser.jclinit; }

    method jclinit() {
        return if $jci_WholesaleUser;
        $jci_WholesaleUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_WholesaleUser() {
        self;
    }
    method jinit_WholesaleUser_0() {
        self.jinit_User_0();
        self.initFields_WholesaleUser();
        self;
    }
    method jinit_WholesaleUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_WholesaleUser();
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


JR.register('org::allbinary::business::user::modules::customer::wholesale::WholesaleUser', org::allbinary::business::user::modules::customer::wholesale::WholesaleUser);

