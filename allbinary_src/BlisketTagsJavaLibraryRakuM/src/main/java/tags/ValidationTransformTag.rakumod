# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::TransformTag;
my $jci_ValidationTransformTag;

class tags::ValidationTransformTag is tags::TransformTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_xslFile is rw = Any;
    has $.jf_logic is rw = False;

    submethod TWEAK() { $jci_ValidationTransformTag or tags::ValidationTransformTag.jclinit; }

    method jclinit() {
        return if $jci_ValidationTransformTag;
        $jci_ValidationTransformTag = True;
        tags::TransformTag.jclinit;
    }

    method initFields_ValidationTransformTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ValidationTransformTag_0() {
        self.jinit_TransformTag_1(JR.c('taghelpers::ValidatedViewHelperFactory').new.jinit_ValidatedViewHelperFactory_0());
        self.initFields_ValidationTransformTag();
        $!jf_logic = True;
        self;
    }
    method setXsl_1($value is copy) {
        $!jf_xslFile = $value;
        self.setTemplateFile_1($!jf_xslFile);
    }
    method setLogic_1($logic is copy) {
        $!jf_logic = $logic;
    }
    method isValid_0() {
        {
            my $helperClass = JR.getClass(self.getHelper_0());
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_IS_VALID, Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN70121 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70121, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70121;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70121);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $addressHelperClass = JR.getClass(self.getHelper_0());
            my $method = $addressHelperClass.getMethod_2('validationInfo', Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result;
            CATCH { default {
                my $jcaughtN70552 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70552, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70552;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'validationInfo()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70552);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                my $request = self.jf_pageContext.getRequest_0();
                $stringBuffer.append_1('ValidationViewTag Start For: ');
                $stringBuffer.append_1(self.getName_0());
                $stringBuffer.append_1("\nView FIle: ");
                $stringBuffer.append_1(self.getObjectFile_0());
                $stringBuffer.append_1("\nRequest URI: ");
                $stringBuffer.append_1($request.getRequestURI_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            self.setHelper_0();
            if (self.isValid_0()) {
                self.tags::TransformTag::doStartTag_0();
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('View File: ');
                    $stringBuffer.append_1(self.getObjectFile_0());
                    $stringBuffer.append_1("\nLogic includes body if true=");
                    $stringBuffer.appendboolean_1($!jf_logic);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
                }
                if ($!jf_logic) {
                    return self.jsget_EVAL_BODY_INCLUDE;
                } else {
                    return self.jsget_SKIP_BODY;
                }
            } else {
                self.jf_pageContext.getOut_0().print_1(self.validationInfo_0());
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('View File: ');
                    $stringBuffer.append_1(self.getObjectFile_0());
                    $stringBuffer.append_1("\nisValid()=false");
                    $stringBuffer.append_1("\nLogic skips body if true=");
                    $stringBuffer.appendboolean_1($!jf_logic);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
                }
                if ($!jf_logic) {
                    return self.jsget_SKIP_BODY;
                } else {
                    return self.jsget_EVAL_BODY_INCLUDE;
                }
            }
            CATCH { default {
                my $jcaughtN70952 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70952, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70952;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN70952, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70952;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70952);
                }
            } }
        }
    }
    method doEndTag_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3('Tag Ended', self, 'doEndTag');
        }
        $!jf_logic = True;
        return self.tags::TransformTag::doEndTag_0();
    }
}


JR.register('tags::ValidationTransformTag', tags::ValidationTransformTag);

