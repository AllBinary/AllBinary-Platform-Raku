# Generated Code Do Not Modify
# package tags.admin
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_UserTag;

class tags::admin::UserTag is tags::StoreValidationTransformTag {
    has $.jf_role is rw = Any;

    submethod TWEAK() { $jci_UserTag or tags::admin::UserTag.jclinit; }

    method jclinit() {
        return if $jci_UserTag;
        $jci_UserTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_UserTag() {
        self;
    }
    method jinit_UserTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_UserTag();
        self;
    }
    method setRole_1($value is copy) {
        $!jf_role = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME, $!jf_role);
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) == 0)) {
                    self.setName_1('New User View');
                    self.setObjectFile_1('views.admin.user.NewUserView');
                } elsif (((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0().jf_INSERT_INTO) == 0))) {
                    self.setName_1('Add Validation User View');
                    self.setObjectFile_1('views.admin.user.AddValidationUserView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Validation User View');
                    self.setObjectFile_1('views.admin.user.ViewValidationUserView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) == 0)) {
                    self.setName_1('Validation User View');
                    self.setObjectFile_1('views.admin.user.EditValidationUserView');
                } elsif (((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0().jf_UPDATE) == 0))) {
                    self.setName_1('Update Validation User View');
                    self.setObjectFile_1('views.admin.user.UpdateValidationUserView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    self.setName_1('Delete Validation User View');
                    self.setObjectFile_1('views.admin.user.DeleteValidationUserView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_BACKUP) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_RESTORE) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DROP) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_CREATE) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN68102 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68102, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68102;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN68102);
                }
            } }
        }
    }
}


JR.register('tags::admin::UserTag', tags::admin::UserTag);

