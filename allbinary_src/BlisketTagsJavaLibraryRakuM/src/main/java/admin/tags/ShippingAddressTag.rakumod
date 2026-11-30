# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_ShippingAddressTag;

class admin::tags::ShippingAddressTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressTag or admin::tags::ShippingAddressTag.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressTag;
        $jci_ShippingAddressTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_ShippingAddressTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingAddressTag_0() {
        self.jinit_TableTag_0();
        self.initFields_ShippingAddressTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::ShippingAddressHelperFactory').new.jinit_ShippingAddressHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::ShippingAddressHelperFactory').new.jinit_ShippingAddressHelperFactory_0());
        self;
    }
    method setValue_1($value is copy) {
        $!jf_value = $value;
    }
    method set_0() {
        {
            my $anyType = JR.c('admin::taghelpers::ShippingAddressHelperFactory').new.jinit_ShippingAddressHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('set', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70019 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70019, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70019;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70019, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70019;
            my $error = 'Failed to set Shipping Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'set()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70019);
                }
            } }
        }
    }
    method setToBillingAddress_0() {
        {
            my $anyType = JR.c('admin::taghelpers::ShippingAddressHelperFactory').new.jinit_ShippingAddressHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('setToBillingAddress', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70556 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70556, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70556;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70556, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70556;
            my $error = 'Failed Setting Shipping address to Billing Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setShippingAddressToBillingAddress()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70556);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_SELECT) == 0)) {
                        self.set_0();
                        return self.jf_EVAL_BODY_INCLUDE;
                    } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_SETTOBILLINGADDRESS) == 0)) {
                        self.setToBillingAddress_0();
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71093 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71093, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71093;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71093, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71093;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71093);
                }
            } }
        }
    }
}


JR.register('admin::tags::ShippingAddressTag', admin::tags::ShippingAddressTag);

