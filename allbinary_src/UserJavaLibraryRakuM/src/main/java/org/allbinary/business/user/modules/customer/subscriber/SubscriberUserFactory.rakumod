# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.subscriber
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_SubscriberUserFactory;

class org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_SubscriberUserFactory or org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory.jclinit; }

    method jclinit() {
        return if $jci_SubscriberUserFactory;
        $jci_SubscriberUserFactory = True;
    }

    method initFields_SubscriberUserFactory() {
        self;
    }
    method jinit_SubscriberUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_SubscriberUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::customer::subscriber::SubscriberUser').new.jinit_SubscriberUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::customer::subscriber::SubscriberUser').new.jinit_SubscriberUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory', org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory);

