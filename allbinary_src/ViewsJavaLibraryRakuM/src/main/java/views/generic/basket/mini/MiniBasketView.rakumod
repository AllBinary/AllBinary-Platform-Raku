# Generated Code Do Not Modify
# package views.generic.basket.mini
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_MiniBasketView;

class views::generic::basket::mini::MiniBasketView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_MiniBasketView or views::generic::basket::mini::MiniBasketView.jclinit; }

    method jclinit() {
        return if $jci_MiniBasketView;
        $jci_MiniBasketView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_MiniBasketView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_MiniBasketView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_MiniBasketView();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $basketInterface = self.getWeblisketSession_0().getOrder_0().getBasket_0();
            my $basketNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_BASKET);
            my $totalNumberNode = $document.createElement_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_ITEMS);
            my $totalNumberTextNode = $document.createTextNode_1($basketInterface.getNumberOfItems_0().toString_0());
            $totalNumberNode.appendChild_1($totalNumberTextNode);
            my $totalWeightNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_TOTALWEIGHT);
            my $totalWeightTextNode = $document.createTextNode_1($basketInterface.getTotalWeight_0().toString_0());
            $totalWeightNode.appendChild_1($totalWeightTextNode);
            my $subTotalNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_SUBTOTAL);
            my $subTotalTextNode = $document.createTextNode_1($basketInterface.getSubTotal_0().toString_0());
            $subTotalNode.appendChild_1($subTotalTextNode);
            $basketNode.appendChild_1($totalNumberNode);
            $basketNode.appendChild_1($totalWeightNode);
            $basketNode.appendChild_1($subTotalNode);
            return $basketNode;
            CATCH { default {
                my $jcaughtN70601 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70601, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70601;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70601);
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
                my $jcaughtN71610 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71610, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71610;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71610);
                }
            } }
        }
    }
}


JR.register('views::generic::basket::mini::MiniBasketView', views::generic::basket::mini::MiniBasketView);

