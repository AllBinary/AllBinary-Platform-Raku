# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_OrderItemsRequestHelper;

class admin::taghelpers::OrderItemsRequestHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_groupId is rw = Any;
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_OrderItemsRequestHelper or admin::taghelpers::OrderItemsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_OrderItemsRequestHelper;
        $jci_OrderItemsRequestHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_OrderItemsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderItemsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_OrderItemsRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        $!jf_groupId = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP);
        $!jf_status = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
    }
    method setOrderStatus_1($newStatus is copy) {
        {
            if ((!($newStatus).defined)) {
                $newStatus = $!jf_status;
            }
            my $success = (JR.s('Status successfully set to: ') ~ JR.s($newStatus));
            JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory').getInstance_0().setStatus_3($!jf_id, $!jf_groupId, $newStatus);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'setOrderStatus(newStatus)');
            }
            return $success;
            CATCH { default {
                my $jcaughtN69828 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69828, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69828;
            my $error = 'Failed to view order table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus(newStatus)', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69828);
                }
            } }
        }
    }
    method setOrderStatus_0() {
        {
            my $success = (JR.s('Status successfully set to: ') ~ JR.s($!jf_status));
            JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory').getInstance_0().setStatus_3($!jf_id, $!jf_groupId, $!jf_status);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'setOrderStatus(newStatus)');
            }
            return $success;
            CATCH { default {
                my $jcaughtN70353 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70353, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70353;
            my $error = 'Failed to view order table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus(newStatus)', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70353);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::OrderItemsRequestHelper', admin::taghelpers::OrderItemsRequestHelper);

