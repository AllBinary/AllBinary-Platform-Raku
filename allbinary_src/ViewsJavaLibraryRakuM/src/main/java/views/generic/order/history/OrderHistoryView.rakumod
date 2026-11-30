# Generated Code Do Not Modify
# package views.generic.order.history
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_OrderHistoryView;

class views::generic::order::history::OrderHistoryView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_shipped is rw = Any;
    has $.jf_partiallyShipped is rw = Any;
    has $.jf_processing is rw = Any;
    has $.jf_preprocessing is rw = Any;
    has $.jf_cancelled is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryView or views::generic::order::history::OrderHistoryView.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryView;
        $jci_OrderHistoryView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_OrderHistoryView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_OrderHistoryView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        $!jf_preprocessing = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSINGNAME);
        $!jf_shipped = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDNAME);
        $!jf_partiallyShipped = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPEDNAME);
        $!jf_processing = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSINGNAME);
        $!jf_cancelled = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLEDNAME);
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ORDERS);
            my $orderHistoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity').new.jinit_OrderHistoryEntity_0();
            my $orderReviewVector = $orderHistoryEntity.getOrders_1(self.getWeblisketSession_0().getUserName_0());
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
                my $jcaughtN76177 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76177, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76177;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76177);
                }
            } }
        }
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN77625 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77625, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77625;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN77625);
                }
            } }
        }
    }
}


JR.register('views::generic::order::history::OrderHistoryView', views::generic::order::history::OrderHistoryView);

