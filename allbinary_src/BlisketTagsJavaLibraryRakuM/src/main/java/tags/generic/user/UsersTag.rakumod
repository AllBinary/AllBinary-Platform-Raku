# Generated Code Do Not Modify
# package tags.generic.user
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_UsersTag;

class tags::generic::user::UsersTag is tags::StoreValidationTransformTag {
    has $.jf_role is rw = Any;

    submethod TWEAK() { $jci_UsersTag or tags::generic::user::UsersTag.jclinit; }

    method jclinit() {
        return if $jci_UsersTag;
        $jci_UsersTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_UsersTag() {
        self;
    }
    method jinit_UsersTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_UsersTag();
        self;
    }
    method setRole_1($value is copy) {
        $!jf_role = $value;
    }
    method doStartTag_0() {
        {
            self.setName_1('Generic Users View');
            self.setObjectFile_1('views.generic.user.UsersValidationView');
            if (((self.getCommand_0()).defined)) {
                self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME, $!jf_role);
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67542 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67542, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67542;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67542);
                }
            } }
        }
    }
}


JR.register('tags::generic::user::UsersTag', tags::generic::user::UsersTag);

