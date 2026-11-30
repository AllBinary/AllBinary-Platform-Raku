# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_ShippingTag;

class admin::tags::ShippingTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_ShippingTag or admin::tags::ShippingTag.jclinit; }

    method jclinit() {
        return if $jci_ShippingTag;
        $jci_ShippingTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_ShippingTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_ShippingTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method setShippingType_0() {
        {
            my $anyType = JR.c('admin::taghelpers::ShippingHelperFactory').new.jinit_ShippingHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('setShippingType', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN71204 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71204, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71204;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71204, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71204;
            my $error = 'Failed to view Shipping Type';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setShippingType()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71204);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if ((($!jf_command).defined)) {
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                $!jf_propertiesHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_SETSHIPPINGTYPE) == 0)) {
                    self.setShippingType_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71741 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71741, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71741;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71741, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71741;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71741);
                }
            } }
        }
    }
}


JR.register('admin::tags::ShippingTag', admin::tags::ShippingTag);

