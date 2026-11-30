# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.customer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_CustomerStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_CustomerStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomerStoreAdminUserFactory;
        $jci_CustomerStoreAdminUserFactory = True;
    }

    method initFields_CustomerStoreAdminUserFactory() {
        self;
    }
    method jinit_CustomerStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_CustomerStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUser').new.jinit_CustomerStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUser').new.jinit_CustomerStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory);

