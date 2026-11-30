# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::HelperTag;
my $jci_StoreWorkFlowTag;

class tags::StoreWorkFlowTag is tags::HelperTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_viewName is rw = Any;
    has $.jf_viewFile is rw = Any;

    submethod TWEAK() { $jci_StoreWorkFlowTag or tags::StoreWorkFlowTag.jclinit; }

    method jclinit() {
        return if $jci_StoreWorkFlowTag;
        $jci_StoreWorkFlowTag = True;
        tags::HelperTag.jclinit;
    }

    method initFields_StoreWorkFlowTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreWorkFlowTag_0() {
        self.jinit_HelperTag_1(JR.c('taghelpers::StoreTagWorkFlowHelperFactory').new.jinit_StoreTagWorkFlowHelperFactory_0());
        self.initFields_StoreWorkFlowTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method setName_1($value is copy) {
        $!jf_viewName = $value;
        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $!jf_viewName);
    }
    method process_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_PROCESS);
            }
            my $helperClass = JR.getClass(self.getHelper_0());
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_PROCESS, Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result.intValue_0();
            CATCH { default {
                my $jcaughtN70103 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70103, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70103;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70103);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            self.setHelper_0();
            return self.process_0();
            CATCH { default {
                my $jcaughtN70667 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70667, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70667;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN70667, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70667;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70667);
                }
            } }
        }
    }
}


JR.register('tags::StoreWorkFlowTag', tags::StoreWorkFlowTag);

