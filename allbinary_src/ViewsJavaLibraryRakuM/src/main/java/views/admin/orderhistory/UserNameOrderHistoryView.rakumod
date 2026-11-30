# Generated Code Do Not Modify
# package views.admin.orderhistory
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UserNameOrderHistoryView;

class views::admin::orderhistory::UserNameOrderHistoryView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::control::validate::ValidationComponentInterface does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_shipped is rw = Any;
    has $.jf_partiallyShipped is rw = Any;
    has $.jf_processing is rw = Any;
    has $.jf_preprocessing is rw = Any;
    has $.jf_cancelled is rw = Any;
    has $.jf_ON is rw = Any;

    submethod TWEAK() { $jci_UserNameOrderHistoryView or views::admin::orderhistory::UserNameOrderHistoryView.jclinit; }

    method jclinit() {
        return if $jci_UserNameOrderHistoryView;
        $jci_UserNameOrderHistoryView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_UserNameOrderHistoryView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_ON = 'on';
        self;
    }
    method jinit_UserNameOrderHistoryView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_UserNameOrderHistoryView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        $!jf_userName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $!jf_preprocessing = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSINGNAME);
        $!jf_shipped = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDNAME);
        $!jf_partiallyShipped = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPEDNAME);
        $!jf_processing = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSINGNAME);
        $!jf_cancelled = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLEDNAME);
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN76724 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76724, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76724;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76724);
                }
            } }
        }
    }
    method toXmlNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ORDERS);
            my $orderHistoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity').new.jinit_OrderHistoryEntity_0();
            my $orderReviewVector = $orderHistoryEntity.getOrders_1($!jf_userName);
            my $size = $orderReviewVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $orderHistory = $orderReviewVector.get_1($index);
                my $orderHistoryNode = $orderHistory.toXmlNode_1($document);
                my $orderNode = $document.createElement_1($orderHistory.getPaymentMethod_0());
                $node.appendChild_1($orderHistory.toXmlNode_1($document));
            }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Attempt to View a users order history', self, 'view');
            }
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSINGNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSING));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSINGNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSING));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLEDNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLED));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPEDNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPED));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEWNAME, JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW));
            return $node;
            CATCH { default {
                my $jcaughtN76971 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76971, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76971;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN76971);
                }
            } }
        }
    }
    method isValid_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3('Started', self, self.jf_commonStrings.jf_IS_VALID);
        }
        if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName), True))) {
            return True;
        }
        return False;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        if ((!($!jf_userName).defined)) {
            return 'No User Name Specified<br />';
        }
        if ((JR.same(JR.c('org::allbinary::business::user::username::UserName').getInstance_0().isValid_1($!jf_userName), False))) {
            return 'Invalid User Name<br />';
        }
        return 'Unknown Error<br />';
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::HttpStoreComponentView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::orderhistory::UserNameOrderHistoryView', views::admin::orderhistory::UserNameOrderHistoryView);

