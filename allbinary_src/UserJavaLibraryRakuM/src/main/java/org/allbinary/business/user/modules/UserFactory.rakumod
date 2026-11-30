# Generated Code Do Not Modify
# package org.allbinary.business.user.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_UserFactory;

class org::allbinary::business::user::modules::UserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_UserFactory or org::allbinary::business::user::modules::UserFactory.jclinit; }

    method jclinit() {
        return if $jci_UserFactory;
        $jci_UserFactory = True;
    }

    method initFields_UserFactory() {
        self;
    }
    method jinit_UserFactory_0() {
        self.jinit_Object_0();
        self.initFields_UserFactory();
        self;
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::User').new.jinit_User_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::UserFactory', org::allbinary::business::user::modules::UserFactory);

