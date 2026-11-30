# Generated Code Do Not Modify
# package tags.admin
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_UserNameOrderHistoryTag;

class tags::admin::UserNameOrderHistoryTag is tags::StoreValidationTransformTag {
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_UserNameOrderHistoryTag or tags::admin::UserNameOrderHistoryTag.jclinit; }

    method jclinit() {
        return if $jci_UserNameOrderHistoryTag;
        $jci_UserNameOrderHistoryTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_UserNameOrderHistoryTag() {
        self;
    }
    method jinit_UserNameOrderHistoryTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_UserNameOrderHistoryTag();
        self;
    }
    method setStatus_1($value is copy) {
        $!jf_status = $value;
    }
    method doStartTag_0() {
        {
            self.setName_1('Range Order History View');
            self.setObjectFile_1('views.admin.orderhistory.UserNameOrderHistoryView');
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67506 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67506, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67506;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67506);
                }
            } }
        }
    }
}


JR.register('tags::admin::UserNameOrderHistoryTag', tags::admin::UserNameOrderHistoryTag);

