# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.affiliate
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_AffiliateUser;

class org::allbinary::business::user::modules::customer::affiliate::AffiliateUser is org::allbinary::business::user::modules::User {
    has $.jf_affiliateSales is rw = Any;

    submethod TWEAK() { $jci_AffiliateUser or org::allbinary::business::user::modules::customer::affiliate::AffiliateUser.jclinit; }

    method jclinit() {
        return if $jci_AffiliateUser;
        $jci_AffiliateUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_AffiliateUser() {
        self;
    }
    method jinit_AffiliateUser_0() {
        self.jinit_User_0();
        self.initFields_AffiliateUser();
        $!jf_affiliateSales = JR.c('org::allbinary::business::advertisement::affiliate::sales::AffiliateSales').new.jinit_AffiliateSales_0();
        self;
    }
    method jinit_AffiliateUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_AffiliateUser();
        $!jf_affiliateSales = JR.c('org::allbinary::business::advertisement::affiliate::sales::AffiliateSales').new.jinit_AffiliateSales_0();
        self;
    }
    method validateSession_1($weblisketSession is copy) {
        self.org::allbinary::business::user::modules::User::validateSession_1($weblisketSession);
        self.updateSession_1($weblisketSession);
    }
    method updateSession_1($weblisketSession is copy) {
        $weblisketSession.setStoreName_1(self.getPermissions_0());
    }
    method isSessionValid_0() {
        return $!jf_affiliateSales.isValid_0();
    }
}


JR.register('org::allbinary::business::user::modules::customer::affiliate::AffiliateUser', org::allbinary::business::user::modules::customer::affiliate::AffiliateUser);

