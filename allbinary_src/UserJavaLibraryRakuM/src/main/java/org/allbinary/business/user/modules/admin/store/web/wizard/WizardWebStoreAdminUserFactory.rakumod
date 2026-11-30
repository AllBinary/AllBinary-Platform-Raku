# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.wizard
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_WizardWebStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_WizardWebStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_WizardWebStoreAdminUserFactory;
        $jci_WizardWebStoreAdminUserFactory = True;
    }

    method initFields_WizardWebStoreAdminUserFactory() {
        self;
    }
    method jinit_WizardWebStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_WizardWebStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUser').new.jinit_WizardWebStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUser').new.jinit_WizardWebStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory);

