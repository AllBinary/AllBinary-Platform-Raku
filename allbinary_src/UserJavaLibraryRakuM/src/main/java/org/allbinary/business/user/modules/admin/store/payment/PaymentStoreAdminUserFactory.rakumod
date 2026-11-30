# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.payment
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_PaymentStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_PaymentStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentStoreAdminUserFactory;
        $jci_PaymentStoreAdminUserFactory = True;
    }

    method initFields_PaymentStoreAdminUserFactory() {
        self;
    }
    method jinit_PaymentStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUser').new.jinit_PaymentStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUser').new.jinit_PaymentStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory);

