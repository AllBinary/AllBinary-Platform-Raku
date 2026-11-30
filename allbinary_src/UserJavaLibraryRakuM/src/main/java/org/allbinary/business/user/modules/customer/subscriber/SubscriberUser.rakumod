# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.subscriber
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_SubscriberUser;

class org::allbinary::business::user::modules::customer::subscriber::SubscriberUser is org::allbinary::business::user::modules::User {
    has $.jf_subscription is rw = Any;

    submethod TWEAK() { $jci_SubscriberUser or org::allbinary::business::user::modules::customer::subscriber::SubscriberUser.jclinit; }

    method jclinit() {
        return if $jci_SubscriberUser;
        $jci_SubscriberUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_SubscriberUser() {
        self;
    }
    method jinit_SubscriberUser_0() {
        self.jinit_User_0();
        self.initFields_SubscriberUser();
        $!jf_subscription = JR.c('org::allbinary::business::user::subscription::Subscription').new.jinit_Subscription_0();
        self;
    }
    method jinit_SubscriberUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_SubscriberUser();
        $!jf_subscription = JR.c('org::allbinary::business::user::subscription::Subscription').new.jinit_Subscription_0();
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
        return $!jf_subscription.isSubscribed_0();
    }
}


JR.register('org::allbinary::business::user::modules::customer::subscriber::SubscriberUser', org::allbinary::business::user::modules::customer::subscriber::SubscriberUser);

