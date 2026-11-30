# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_OrderItemsTag;

class admin::tags::OrderItemsTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_OrderItemsTag or admin::tags::OrderItemsTag.jclinit; }

    method jclinit() {
        return if $jci_OrderItemsTag;
        $jci_OrderItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_OrderItemsTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_OrderItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::OrderItemsHelperFactory').new.jinit_OrderItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::OrderItemsRequestHelperFactory').new.jinit_OrderItemsRequestHelperFactory_0());
        self;
    }
    method setStatus_1($value is copy) {
        $!jf_status = $value;
    }
    method setOrderStatus_0() {
        {
            my $anyType = JR.c('admin::taghelpers::OrderItemsRequestHelperFactory').new.jinit_OrderItemsRequestHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            if ((!($!jf_status).defined)) {
                my $helperClass = JR.getClass($anyType);
                my $method = $helperClass.getMethod_2('setOrderStatus', Any);
                my $result = $method.invoke_2($anyType, Any);
                return $result;
            } else {
                my $helperClass = JR.getClass($anyType);
                my $methodParams = [JR.getClass($!jf_status),];
                my $method = $helperClass.getMethod_2('setOrderStatus', $methodParams);
                my $methodArgs = [$!jf_status,];
                my $result = $method.invoke_2($anyType, $methodArgs);
                return $result;
            }
            CATCH { default {
                my $jcaughtN70202 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70202, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70202;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70202, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70202;
            my $error = (JR.s('Failed to set Order status to: ') ~ JR.s($!jf_status));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70202);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $!jf_status);
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SETSTATUS) == 0)) {
                        self.jf_pageContext.getOut_0().print_1(self.setOrderStatus_0());
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71087 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71087, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71087;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71087, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71087;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71087);
                }
            } }
        }
    }
}


JR.register('admin::tags::OrderItemsTag', admin::tags::OrderItemsTag);

