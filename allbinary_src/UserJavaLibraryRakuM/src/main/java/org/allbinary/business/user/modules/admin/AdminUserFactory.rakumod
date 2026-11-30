# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_AdminUserFactory;

class org::allbinary::business::user::modules::admin::AdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_AdminUserFactory or org::allbinary::business::user::modules::admin::AdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_AdminUserFactory;
        $jci_AdminUserFactory = True;
    }

    method initFields_AdminUserFactory() {
        self;
    }
    method jinit_AdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::AdminUser').new.jinit_AdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::AdminUser').new.jinit_AdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::AdminUserFactory', org::allbinary::business::user::modules::admin::AdminUserFactory);

