# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::transform::info::TransformInfoTag;
my $jci_TransformTag;

class tags::TransformTag is tags::transform::info::TransformInfoTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformTag or tags::TransformTag.jclinit; }

    method jclinit() {
        return if $jci_TransformTag;
        $jci_TransformTag = True;
        tags::transform::info::TransformInfoTag.jclinit;
    }

    method initFields_TransformTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformTag_0() {
        self.jinit_TransformInfoTag_1(JR.c('taghelpers::ViewHelperFactory').new.jinit_ViewHelperFactory_0());
        self.initFields_TransformTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method jinit_TransformTag_1($tagHelperFactoryInterface is copy) {
        self.jinit_TransformInfoTag_1($tagHelperFactoryInterface);
        self.initFields_TransformTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method view_0() {
        {
            my $result = JR.getClass(self.getHelper_0()).getMethod_2('view', Any).invoke_2(self.getHelper_0(), Any);
            return $result;
            CATCH { default {
                my $jcaughtN69227 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69227, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69227;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69227);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3((JR.s("Creating with: \n") ~ JR.s(self.getPropertiesHashMap_0().toString_0())), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('ViewTag Start For: ');
                $stringBuffer.append_1(self.getName_0());
                $stringBuffer.append_1("\nViewFile: ");
                $stringBuffer.append_1(self.getObjectFile_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            self.setHelper_0();
            self.jf_pageContext.getOut_0().print_1(self.view_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3('Tag End', self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN69557 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69557, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69557;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN69557, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69557;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN69557);
                }
            } }
        }
    }
}


JR.register('tags::TransformTag', tags::TransformTag);

