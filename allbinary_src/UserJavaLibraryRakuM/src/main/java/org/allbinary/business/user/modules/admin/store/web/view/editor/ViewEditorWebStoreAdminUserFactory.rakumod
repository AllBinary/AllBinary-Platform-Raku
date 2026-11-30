# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.view.editor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_ViewEditorWebStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_ViewEditorWebStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_ViewEditorWebStoreAdminUserFactory;
        $jci_ViewEditorWebStoreAdminUserFactory = True;
    }

    method initFields_ViewEditorWebStoreAdminUserFactory() {
        self;
    }
    method jinit_ViewEditorWebStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_ViewEditorWebStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUser').new.jinit_ViewEditorWebStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUser').new.jinit_ViewEditorWebStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory);

