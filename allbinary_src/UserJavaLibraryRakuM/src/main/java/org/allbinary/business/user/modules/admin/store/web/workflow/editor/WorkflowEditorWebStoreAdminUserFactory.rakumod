# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::UserFactoryInterface;
my $jci_WorkflowEditorWebStoreAdminUserFactory;

class org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory is java::lang::Object does org::allbinary::business::user::UserFactoryInterface {

    submethod TWEAK() { $jci_WorkflowEditorWebStoreAdminUserFactory or org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory.jclinit; }

    method jclinit() {
        return if $jci_WorkflowEditorWebStoreAdminUserFactory;
        $jci_WorkflowEditorWebStoreAdminUserFactory = True;
    }

    method initFields_WorkflowEditorWebStoreAdminUserFactory() {
        self;
    }
    method jinit_WorkflowEditorWebStoreAdminUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_WorkflowEditorWebStoreAdminUserFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser').new.jinit_WorkflowEditorWebStoreAdminUser_0();
    }
    method getInstance_1($hashMap is copy) {
        return JR.c('org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser').new.jinit_WorkflowEditorWebStoreAdminUser_1($hashMap);
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory', org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory);

