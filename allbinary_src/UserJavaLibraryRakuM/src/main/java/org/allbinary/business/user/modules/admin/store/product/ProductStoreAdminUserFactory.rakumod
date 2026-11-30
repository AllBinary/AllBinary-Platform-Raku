# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.product
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_ProductStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_ProductStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_ProductStoreAdminUserFactory;
        $jci_ProductStoreAdminUserFactory = True;
    }

    method initFields_ProductStoreAdminUserFactory() {
        self;
    }
    method jinit_ProductStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProductStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUser').new.jinit_ProductStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUser').new.jinit_ProductStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory);

