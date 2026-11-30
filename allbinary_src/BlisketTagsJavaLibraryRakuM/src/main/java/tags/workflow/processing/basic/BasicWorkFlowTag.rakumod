# Generated Code Do Not Modify
# package tags.workflow.processing.basic
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreWorkFlowTag;
my $jci_BasicWorkFlowTag;

class tags::workflow::processing::basic::BasicWorkFlowTag is tags::StoreWorkFlowTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicWorkFlowTag or tags::workflow::processing::basic::BasicWorkFlowTag.jclinit; }

    method jclinit() {
        return if $jci_BasicWorkFlowTag;
        $jci_BasicWorkFlowTag = True;
        tags::StoreWorkFlowTag.jclinit;
    }

    method initFields_BasicWorkFlowTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicWorkFlowTag_0() {
        self.jinit_StoreWorkFlowTag_0();
        self.initFields_BasicWorkFlowTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, 'workflows.template.data.BasicStoreWorkFlow');
            return self.tags::StoreWorkFlowTag::doStartTag_0();
            CATCH { default {
                my $jcaughtN68706 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68706, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68706;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN68706);
                }
            } }
        }
    }
}


JR.register('tags::workflow::processing::basic::BasicWorkFlowTag', tags::workflow::processing::basic::BasicWorkFlowTag);

