# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.review
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_ReviewOrderStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_ReviewOrderStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_ReviewOrderStoreAdminUserFactory;
        $jci_ReviewOrderStoreAdminUserFactory = True;
    }

    method initFields_ReviewOrderStoreAdminUserFactory() {
        self;
    }
    method jinit_ReviewOrderStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_ReviewOrderStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUser').new.jinit_ReviewOrderStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUser').new.jinit_ReviewOrderStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory);

