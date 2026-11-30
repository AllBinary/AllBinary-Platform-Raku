# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_OrderHistoryTag;

class admin::tags::OrderHistoryTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryTag or admin::tags::OrderHistoryTag.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryTag;
        $jci_OrderHistoryTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_OrderHistoryTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryTag_0() {
        self.jinit_TableTag_0();
        self.initFields_OrderHistoryTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::OrderHistoryHelperFactory').new.jinit_OrderHistoryHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::OrderHistoryRequestHelperFactory').new.jinit_OrderHistoryRequestHelperFactory_0());
        self;
    }
    method setStatus_1($value is copy) {
        $!jf_status = $value;
    }
    method setOrderStatus_0() {
        {
            my $request = self.jf_pageContext.getRequest_0();
            my $anyType = JR.c('admin::taghelpers::OrderHistoryRequestHelperFactory').new.jinit_OrderHistoryRequestHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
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
                my $jcaughtN70227 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70227, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70227;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70227, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70227;
            my $error = 'Failed to set Order Status';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70227);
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
                        self.setOrderStatus_0();
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71151 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71151, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71151;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71151, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71151;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71151);
                }
            } }
        }
    }
}


JR.register('admin::tags::OrderHistoryTag', admin::tags::OrderHistoryTag);

