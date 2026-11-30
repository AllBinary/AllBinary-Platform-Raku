# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_StoreFrontsTag;

class admin::tags::StoreFrontsTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreFrontsTag or admin::tags::StoreFrontsTag.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsTag;
        $jci_StoreFrontsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_StoreFrontsTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreFrontsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_StoreFrontsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::StoreFrontsHelperFactory').new.jinit_StoreFrontsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::StoreFrontsRequestHelperFactory').new.jinit_StoreFrontsRequestHelperFactory_0());
        self;
    }
    method generateSelect_0() {
        {
            my $anyType = self.getTagHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('generateSelect', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN69803 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69803, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69803;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69803, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69803;
            my $error = 'Failed to generate storefronts select';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'generateSelect()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69803);
                }
            } }
        }
    }
    method install_0() {
        {
            my $anyType = self.getTagRequestHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('install', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70301 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70301, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70301;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70301, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70301;
            my $error = 'Failed to generate storefronts select';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'generateSelect()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70301);
                }
            } }
        }
    }
    method sendStoreCreatedEmails_0() {
        {
            my $anyType = self.getTagRequestHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('sendStoreCreatedEmails', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70799 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70799, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70799;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70799, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70799;
            my $error = 'Failed to send email';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'sendStoreCreatedEmails()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70799);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    my $storeFrontData = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0();
                    if ((self.getCommand_0().compareTo_1($storeFrontData.jf_SELECT) == 0)) {
                        self.jf_pageContext.getOut_0().print_1(self.generateSelect_0());
                    } elsif ((self.getCommand_0().compareTo_1($storeFrontData.jf_INSTALL) == 0)) {
                        self.getPropertiesHashMap_0().put_2('current', self.getCurrent_0());
                        self.getPropertiesHashMap_0().put_2('total', self.getTotal_0());
                        if ((self.getCurrent_0().intValue_0() == self.getTotal_0().intValue_0())) {
                            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
                        }
                        self.install_0();
                    } elsif ((self.getCommand_0().compareTo_1($storeFrontData.jf_INSTALL_COMPLETE) == 0)) {
                        self.sendStoreCreatedEmails_0();
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71297 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71297, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71297;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71297, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71297;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71297);
                }
            } }
        }
    }
}


JR.register('admin::tags::StoreFrontsTag', admin::tags::StoreFrontsTag);

