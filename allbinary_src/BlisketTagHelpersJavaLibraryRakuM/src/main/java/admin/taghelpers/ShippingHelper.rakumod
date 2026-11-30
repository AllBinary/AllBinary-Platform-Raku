# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_ShippingHelper;

class admin::taghelpers::ShippingHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_shippingType is rw = Any;

    submethod TWEAK() { $jci_ShippingHelper or admin::taghelpers::ShippingHelper.jclinit; }

    method jclinit() {
        return if $jci_ShippingHelper;
        $jci_ShippingHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_ShippingHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_ShippingHelper();
        $!jf_pageContext = $pageContext;
        $!jf_request = $pageContext.getRequest_0();
        my $storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        }
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_shippingType = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
    }
    method setShippingType_0() {
        {
            my $success = 'Successfully Set Shipping Type';
            my $order = $!jf_weblisketSession.getOrder_0();
            $order.setShippingMethod_1($!jf_shippingType);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'setShippingType()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71251 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71251, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71251;
            my $error = 'Failed to view Shipping Type';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setShippingType()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71251);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::ShippingHelper', admin::taghelpers::ShippingHelper);

