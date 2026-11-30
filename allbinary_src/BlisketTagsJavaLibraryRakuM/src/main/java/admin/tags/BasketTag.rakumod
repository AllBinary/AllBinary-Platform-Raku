# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_BasketTag;

class admin::tags::BasketTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_BasketTag or admin::tags::BasketTag.jclinit; }

    method jclinit() {
        return if $jci_BasketTag;
        $jci_BasketTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_BasketTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasketTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_BasketTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method isBasketEmpty_0() {
        {
            my $anyType = JR.c('admin::taghelpers::BasketHelperFactory').new.jinit_BasketHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('isBasketEmpty', Any);
            my $emptyBoolean = $method.invoke_2($anyType, Any);
            return $emptyBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN70774 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70774, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70774;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70774, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70774;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isBasketEmpty()', $e);
            }
            return True;
                } else {
                    JR.throw($jcaughtN70774);
                }
            } }
        }
    }
    method addItemToBasket_0() {
        {
            my $anyType = JR.c('admin::taghelpers::BasketRequestHelperFactory').new.jinit_BasketRequestHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('addItemToBasket', Any);
            my $emptyBoolean = $method.invoke_2($anyType, Any);
            return $emptyBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN71245 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71245, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71245;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71245, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71245;
            my $error = 'Failed to add item from Basket';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'addItemToBasket()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71245);
                }
            } }
        }
    }
    method removeItemFromBasket_0() {
        {
            my $anyType = JR.c('admin::taghelpers::BasketRequestHelperFactory').new.jinit_BasketRequestHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('removeItemFromBasket', Any);
            my $emptyBoolean = $method.invoke_2($anyType, Any);
            return $emptyBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN71747 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71747, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71747;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71747, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71747;
            my $error = 'Failed to remove item from Basket';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'removeItemFromBasket()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71747);
                }
            } }
        }
    }
    method adjustBasket_0() {
        {
            my $anyType = JR.c('admin::taghelpers::BasketRequestHelperFactory').new.jinit_BasketRequestHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('adjustBasket', Any);
            my $emptyBoolean = $method.invoke_2($anyType, Any);
            return $emptyBoolean.booleanValue_0();
            CATCH { default {
                my $jcaughtN72249 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72249, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72249;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN72249, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72249;
            my $error = 'Failed to Adjust Basket';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'adjustBasket()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72249);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if ((($!jf_command).defined)) {
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                $!jf_propertiesHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_INSERT) == 0)) {
                    if ((!self.addItemToBasket_0())) {
                        self.jf_pageContext.getOut_0().println_1('Item is not currently being sold.<p/>');
                    }
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_DELETE) == 0)) {
                    self.removeItemFromBasket_0();
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_ADJUST) == 0)) {
                    self.adjustBasket_0();
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_ISEMPTY) == 0)) {
                    if (self.isBasketEmpty_0()) {
                        return self.jf_EVAL_BODY_INCLUDE;
                    } else {
                        return self.jsget_SKIP_BODY;
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN72751 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72751, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72751;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN72751, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72751;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN72751);
                }
            } }
        }
    }
}


JR.register('admin::tags::BasketTag', admin::tags::BasketTag);

