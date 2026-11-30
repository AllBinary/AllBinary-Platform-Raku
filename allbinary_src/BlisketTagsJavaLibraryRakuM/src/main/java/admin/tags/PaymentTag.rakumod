# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_PaymentTag;

class admin::tags::PaymentTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_PaymentTag or admin::tags::PaymentTag.jclinit; }

    method jclinit() {
        return if $jci_PaymentTag;
        $jci_PaymentTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_PaymentTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentTag_0() {
        self.jinit_TableTag_0();
        self.initFields_PaymentTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::PaymentHelperFactory').new.jinit_PaymentHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::PaymentHelperFactory').new.jinit_PaymentHelperFactory_0());
        self;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method select_0() {
        {
            my $anyType = JR.c('admin::taghelpers::PaymentHelperFactory').new.jinit_PaymentHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('select', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN71298 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71298, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71298;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71298, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71298;
            my $error = 'Failed to select Payment';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'selectPayment()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71298);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                $!jf_propertiesHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                if (((self.getCommand_0()).defined)) {
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_SELECT) == 0)) {
                        my $output = self.select_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                        return self.jf_EVAL_BODY_INCLUDE;
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71832 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71832, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71832;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71832, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71832;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71832);
                }
            } }
        }
    }
}


JR.register('admin::tags::PaymentTag', admin::tags::PaymentTag);

