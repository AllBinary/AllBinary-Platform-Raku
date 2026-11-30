# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.view.editor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::User;
my $jci_ViewEditorWebStoreAdminUser;

class org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUser is org::allbinary::business::user::modules::User {

    submethod TWEAK() { $jci_ViewEditorWebStoreAdminUser or org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUser.jclinit; }

    method jclinit() {
        return if $jci_ViewEditorWebStoreAdminUser;
        $jci_ViewEditorWebStoreAdminUser = True;
        org::allbinary::business::user::modules::User.jclinit;
    }

    method initFields_ViewEditorWebStoreAdminUser() {
        self;
    }
    method jinit_ViewEditorWebStoreAdminUser_0() {
        self.jinit_User_0();
        self.initFields_ViewEditorWebStoreAdminUser();
        self;
    }
    method jinit_ViewEditorWebStoreAdminUser_1($userHashMap is copy) {
        self.jinit_User_1($userHashMap);
        self.initFields_ViewEditorWebStoreAdminUser();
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


JR.register('org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUser', org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUser);

