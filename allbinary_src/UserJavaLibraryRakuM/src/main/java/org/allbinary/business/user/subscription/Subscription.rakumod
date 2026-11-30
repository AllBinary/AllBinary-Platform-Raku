# Generated Code Do Not Modify
# package org.allbinary.business.user.subscription
use v6.d;
need JR;
need java::lang::Object;
my $jci_Subscription;

class org::allbinary::business::user::subscription::Subscription is java::lang::Object {

    submethod TWEAK() { $jci_Subscription or org::allbinary::business::user::subscription::Subscription.jclinit; }

    method jclinit() {
        return if $jci_Subscription;
        $jci_Subscription = True;
    }

    method initFields_Subscription() {
        self;
    }
    method jinit_Subscription_0() {
        self.jinit_Object_0();
        self.initFields_Subscription();
        self;
    }
    method isSubscribed_0() {
        return True;
    }
}


JR.register('org::allbinary::business::user::subscription::Subscription', org::allbinary::business::user::subscription::Subscription);

