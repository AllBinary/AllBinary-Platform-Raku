# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_StoreFrontTag;

class admin::tags::StoreFrontTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_StoreFrontTag or admin::tags::StoreFrontTag.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontTag;
        $jci_StoreFrontTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_StoreFrontTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreFrontTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_StoreFrontTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method getCurrentLocation_0() {
        {
            my $anyType = JR.c('admin::taghelpers::StoreFrontHelperFactory').new.jinit_StoreFrontHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('getCurrentLocation', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70912 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70912, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70912;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70912, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70912;
            my $error = 'Failed to retrieve current location';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getCurrentLocation()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70912);
                }
            } }
        }
    }
    method getCurrentHomeLocation_0() {
        {
            my $anyType = JR.c('admin::taghelpers::StoreFrontHelperFactory').new.jinit_StoreFrontHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('getCurrentHomeLocation', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN71414 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71414, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71414;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71414, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71414;
            my $error = 'Failed to retrieve current home location';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getCurrentHomeLocation()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71414);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if ((($!jf_command).defined)) {
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                $!jf_propertiesHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_GETCURRENTLOCATION) == 0)) {
                    self.jf_pageContext.getOut_0().print_1(self.getCurrentLocation_0());
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_GETCURRENTHOMELOCATION) == 0)) {
                    self.jf_pageContext.getOut_0().print_1(self.getCurrentHomeLocation_0());
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71916 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71916, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71916;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71916, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71916;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71916);
                }
            } }
        }
    }
}


JR.register('admin::tags::StoreFrontTag', admin::tags::StoreFrontTag);

