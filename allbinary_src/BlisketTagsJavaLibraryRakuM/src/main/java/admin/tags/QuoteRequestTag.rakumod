# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_QuoteRequestTag;

class admin::tags::QuoteRequestTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeName is rw = Any;

    submethod TWEAK() { $jci_QuoteRequestTag or admin::tags::QuoteRequestTag.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequestTag;
        $jci_QuoteRequestTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_QuoteRequestTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_QuoteRequestTag_0() {
        self.jinit_TableTag_0();
        self.initFields_QuoteRequestTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::QuoteHelperFactory').new.jinit_QuoteHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::QuoteRequestHelperFactory').new.jinit_QuoteRequestHelperFactory_0());
        self;
    }
    method setStoreName_1($storeName is copy) {
        $!jf_storeName = $storeName;
    }
    method email_0() {
        {
            my $anyType = JR.c('admin::taghelpers::QuoteHelperFactory').new.jinit_QuoteHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('email', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70173 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70173, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70173;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70173, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70173;
            my $error = 'Failed to send QuoteRequest emails';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'sendEmail()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70173);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                if ((self.getCommand_0().compareTo_1('EMAIL') == 0)) {
                    self.email_0();
                    return self.jf_EVAL_BODY_INCLUDE;
                } else {
                    return self.admin::tags::TableTag::doStartTag_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN70707 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70707, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70707;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN70707, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70707;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70707);
                }
            } }
        }
    }
}


JR.register('admin::tags::QuoteRequestTag', admin::tags::QuoteRequestTag);

