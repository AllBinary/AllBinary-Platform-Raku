# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::TransformTag;
my $jci_XmlValidationTransformTag;

class tags::XmlValidationTransformTag is tags::TransformTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_XmlValidationTransformTag or tags::XmlValidationTransformTag.jclinit; }

    method jclinit() {
        return if $jci_XmlValidationTransformTag;
        $jci_XmlValidationTransformTag = True;
        tags::TransformTag.jclinit;
    }

    method initFields_XmlValidationTransformTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_XmlValidationTransformTag_0() {
        self.jinit_TransformTag_0();
        self.initFields_XmlValidationTransformTag();
        self;
    }
    method isValid_0() {
        {
            my $helperClass = JR.getClass(self.getHelper_0());
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_IS_VALID, Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN69673 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69673, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69673;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69673);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            self.setHelper_0();
            if (self.isValid_0()) {
                self.tags::TransformTag::doStartTag_0();
                return self.jf_EVAL_BODY_INCLUDE;
            } else {
                self.tags::TransformTag::doStartTag_0();
                return self.jf_SKIP_BODY;
            }
            CATCH { default {
                my $jcaughtN70104 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70104, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70104;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN70104, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70104;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70104);
                }
            } }
        }
    }
}


JR.register('tags::XmlValidationTransformTag', tags::XmlValidationTransformTag);

