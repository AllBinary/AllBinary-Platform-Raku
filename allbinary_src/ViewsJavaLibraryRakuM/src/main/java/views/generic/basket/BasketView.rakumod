# Generated Code Do Not Modify
# package views.generic.basket
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_BasketView;

class views::generic::basket::BasketView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;

    submethod TWEAK() { $jci_BasketView or views::generic::basket::BasketView.jclinit; }

    method jclinit() {
        return if $jci_BasketView;
        $jci_BasketView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_BasketView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasketView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_BasketView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $inventoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            my $basketInterface = self.getWeblisketSession_0().getOrder_0().getBasket_0();
            my $basketNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_BASKET);
            my $itemsAndNumberInBasket = $basketInterface.getItems_0();
            my $numberOfResults = 1;
            my $items = $itemsAndNumberInBasket.keySet_0();
            my $productArray = $items.toArray_0();
            my $size = $productArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $product = JR.newString($productArray[$index]);
                my $itemInterface = $inventoryEntity.getItem_1($product);
                if ((($itemInterface).defined)) {
                    my $basicItemView = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($itemInterface, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
                    my $node = $basicItemView.toXmlNode_1($document);
                    my $numberInBasket = $basketInterface.getNumberOf_1($product).toString_0();
                    $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_ITEMTOTALINBASKET, $numberInBasket));
                    my $itemPrice = $itemInterface.getPrice_0();
                    my $itemTotal = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($itemPrice);
                    $itemTotal.multiply_1($basketInterface.getNumberOf_1($product).intValue_0());
                    $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_ITEMTOTAL, $itemTotal.toString_0()));
                    $basketNode.appendChild_1($node);
                } else {
                    $!jf_logUtil.putF_3((JR.s('Product Failed: ') ~ JR.s($product)), self, 'toXmlNode');
                }
                JR.inc('INT', $numberOfResults, 1);
            }
            }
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
                my $jcaughtN74930 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74930, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74930;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74930);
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
                my $jcaughtN77023 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77023, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77023;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN77023);
                }
            } }
        }
    }
}


JR.register('views::generic::basket::BasketView', views::generic::basket::BasketView);

