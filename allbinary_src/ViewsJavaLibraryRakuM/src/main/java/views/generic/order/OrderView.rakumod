# Generated Code Do Not Modify
# package views.generic.order
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_OrderView;

class views::generic::order::OrderView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_order is rw = Any;
    has $.jf_orderHistory is rw = Any;
    has $.jf_basketReview is rw = Any;

    submethod TWEAK() { $jci_OrderView or views::generic::order::OrderView.jclinit; }

    method jclinit() {
        return if $jci_OrderView;
        $jci_OrderView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_OrderView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_OrderView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        my $id = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        if ((!($id).defined)) {
            $id = self.getWeblisketSession_0().getOrder_0().getId_0();
        }
        $!jf_order = JR.c('org::allbinary::business::user::commerce::inventory::order::Order').new.jinit_Order_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0());
        $!jf_order.setId_1($id);
    }
    method toXmlNode_1($document is copy) {
        {
            my $orderHistoryNode = $!jf_orderHistory.toXmlNode_1($document);
            my $node = $document.createElement_1($!jf_orderHistory.getPaymentMethod_0());
            $orderHistoryNode.appendChild_1($!jf_basketReview.toXmlNode_1($document));
            $node.appendChild_1($orderHistoryNode);
            return $node;
            CATCH { default {
                my $jcaughtN72668 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72668, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72668;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72668);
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
                my $jcaughtN73165 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73165, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73165;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73165);
                }
            } }
        }
    }
}


JR.register('views::generic::order::OrderView', views::generic::order::OrderView);

