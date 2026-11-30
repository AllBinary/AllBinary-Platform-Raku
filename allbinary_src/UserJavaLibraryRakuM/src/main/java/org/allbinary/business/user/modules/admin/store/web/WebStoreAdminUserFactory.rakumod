# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_WebStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_WebStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_WebStoreAdminUserFactory;
        $jci_WebStoreAdminUserFactory = True;
    }

    method initFields_WebStoreAdminUserFactory() {
        self;
    }
    method jinit_WebStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_WebStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUser').new.jinit_WebStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUser').new.jinit_WebStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory);

