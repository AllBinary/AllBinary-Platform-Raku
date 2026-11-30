# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_BillingAddressTag;

class admin::tags::BillingAddressTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_BillingAddressTag or admin::tags::BillingAddressTag.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressTag;
        $jci_BillingAddressTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_BillingAddressTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BillingAddressTag_0() {
        self.jinit_TableTag_0();
        self.initFields_BillingAddressTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::BillingAddressHelperFactory').new.jinit_BillingAddressHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::BillingAddressHelperFactory').new.jinit_BillingAddressHelperFactory_0());
        self;
    }
    method setValue_1($value is copy) {
        $!jf_value = $value;
    }
    method set_0() {
        {
            my $anyType = JR.c('admin::taghelpers::BillingAddressHelperFactory').new.jinit_BillingAddressHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('set', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70029 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70029, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70029;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70029, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70029;
            my $error = 'Failed to set billing Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'set()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70029);
                }
            } }
        }
    }
    method setToShippingAddress_0() {
        {
            my $anyType = JR.c('admin::taghelpers::BillingAddressHelperFactory').new.jinit_BillingAddressHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('setToShippingAddress', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70566 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70566, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70566;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70566, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70566;
            my $error = 'Failed to Set Billing address to Shipping Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setToShippingAddress()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70566);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_SELECT) == 0)) {
                        self.set_0();
                        return self.jf_EVAL_BODY_INCLUDE;
                    } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_SETTOSHIPPINGADDRESS) == 0)) {
                        self.setToShippingAddress_0();
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71103 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71103, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71103;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71103, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71103;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71103);
                }
            } }
        }
    }
}


JR.register('admin::tags::BillingAddressTag', admin::tags::BillingAddressTag);

