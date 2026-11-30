# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.adjust
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_AdjustOrderStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_AdjustOrderStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_AdjustOrderStoreAdminUserFactory;
        $jci_AdjustOrderStoreAdminUserFactory = True;
    }

    method initFields_AdjustOrderStoreAdminUserFactory() {
        self;
    }
    method jinit_AdjustOrderStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdjustOrderStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUser').new.jinit_AdjustOrderStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUser').new.jinit_AdjustOrderStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory);

