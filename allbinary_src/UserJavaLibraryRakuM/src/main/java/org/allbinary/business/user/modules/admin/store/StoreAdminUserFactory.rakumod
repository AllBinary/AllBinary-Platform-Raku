# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_StoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_StoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreAdminUserFactory;
        $jci_StoreAdminUserFactory = True;
    }

    method initFields_StoreAdminUserFactory() {
        self;
    }
    method jinit_StoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::StoreAdminUser').new.jinit_StoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::StoreAdminUser').new.jinit_StoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory);

