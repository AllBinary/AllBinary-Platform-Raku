# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.wholesale
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_WholesaleUserFactory;

class org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_WholesaleUserFactory or org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory.jclinit; }

    method jclinit() {
        return if $jci_WholesaleUserFactory;
        $jci_WholesaleUserFactory = True;
    }

    method initFields_WholesaleUserFactory() {
        self;
    }
    method jinit_WholesaleUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_WholesaleUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::customer::wholesale::WholesaleUser').new.jinit_WholesaleUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::customer::wholesale::WholesaleUser').new.jinit_WholesaleUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory', org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory);

