# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_UserTag;

class admin::tags::UserTag is admin::tags::TableTag {
    has $.jf_role is rw = Any;
    has $.jf_enable is rw = Any;

    submethod TWEAK() { $jci_UserTag or admin::tags::UserTag.jclinit; }

    method jclinit() {
        return if $jci_UserTag;
        $jci_UserTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_UserTag() {
        self;
    }
    method jinit_UserTag_0() {
        self.jinit_TableTag_0();
        self.initFields_UserTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::UserHelperFactory').new.jinit_UserHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::UserHelperFactory').new.jinit_UserHelperFactory_0());
        self;
    }
    method setRole_1($value is copy) {
        $!jf_role = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME, $!jf_role);
    }
    method setEnable_1($value is copy) {
        $!jf_enable = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $!jf_enable);
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                return self.admin::tags::TableTag::doStartTag_0();
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN67539 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67539, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67539;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67539);
                }
            } }
        }
    }
}


JR.register('admin::tags::UserTag', admin::tags::UserTag);

