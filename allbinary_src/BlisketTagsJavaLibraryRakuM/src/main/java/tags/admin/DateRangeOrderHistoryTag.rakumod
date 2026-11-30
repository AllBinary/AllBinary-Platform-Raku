# Generated Code Do Not Modify
# package tags.admin
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_DateRangeOrderHistoryTag;

class tags::admin::DateRangeOrderHistoryTag is tags::StoreValidationTransformTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_DateRangeOrderHistoryTag or tags::admin::DateRangeOrderHistoryTag.jclinit; }

    method jclinit() {
        return if $jci_DateRangeOrderHistoryTag;
        $jci_DateRangeOrderHistoryTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_DateRangeOrderHistoryTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DateRangeOrderHistoryTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_DateRangeOrderHistoryTag();
        self;
    }
    method setStatus_1($value is copy) {
        $!jf_status = $value;
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3('Tag Start', self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            self.setName_1('Range Order History View');
            self.setObjectFile_1('views.admin.orderhistory.DateRangeOrderHistoryView');
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN69290 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69290, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69290;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN69290);
                }
            } }
        }
    }
}


JR.register('tags::admin::DateRangeOrderHistoryTag', tags::admin::DateRangeOrderHistoryTag);

