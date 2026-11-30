# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_WorkflowEditorWebStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_WorkflowEditorWebStoreAdminUser or org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_WorkflowEditorWebStoreAdminUser;
        $jci_WorkflowEditorWebStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_WorkflowEditorWebStoreAdminUser() {
        self;
    }
    method jinit_WorkflowEditorWebStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_WorkflowEditorWebStoreAdminUser();
        self;
    }
    method jinit_WorkflowEditorWebStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_WorkflowEditorWebStoreAdminUser();
        self;
    }
    method validateSession_1($weblisketSession is copy) {
        self.org::allbinary::business::user::modules::User::validateSession_1($weblisketSession);
        self.updateSession_1($weblisketSession);
    }
    method updateSession_1($weblisketSession is copy) {
        $weblisketSession.setStoreName_1(self.getPermissions_0());
    }
}


JR.register('org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser', org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser);

