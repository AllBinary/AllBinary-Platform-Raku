# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.affiliate
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_AffiliateUserFactory;

class org::allbinary::business::user::modules::customer::affiliate::AffiliateUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_AffiliateUserFactory or org::allbinary::business::user::modules::customer::affiliate::AffiliateUserFactory.jclinit; }

    method jclinit() {
        return if $jci_AffiliateUserFactory;
        $jci_AffiliateUserFactory = True;
    }

    method initFields_AffiliateUserFactory() {
        self;
    }
    method jinit_AffiliateUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_AffiliateUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::customer::affiliate::AffiliateUser').new.jinit_AffiliateUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::customer::affiliate::AffiliateUser').new.jinit_AffiliateUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::customer::affiliate::AffiliateUserFactory', org::allbinary::business::user::modules::customer::affiliate::AffiliateUserFactory);

