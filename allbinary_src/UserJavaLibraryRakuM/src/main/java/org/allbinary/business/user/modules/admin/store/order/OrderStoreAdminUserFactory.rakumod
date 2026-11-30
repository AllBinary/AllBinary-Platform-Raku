# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_OrderStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_OrderStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderStoreAdminUserFactory;
        $jci_OrderStoreAdminUserFactory = True;
    }

    method initFields_OrderStoreAdminUserFactory() {
        self;
    }
    method jinit_OrderStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUser').new.jinit_OrderStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUser').new.jinit_OrderStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory);

