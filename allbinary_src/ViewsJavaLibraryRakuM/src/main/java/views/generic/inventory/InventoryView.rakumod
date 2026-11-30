# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_InventoryView;

class views::generic::inventory::InventoryView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InventoryView or views::generic::inventory::InventoryView.jclinit; }

    method jclinit() {
        return if $jci_InventoryView;
        $jci_InventoryView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_InventoryView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InventoryView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_InventoryView();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Starting', self, 'toXmlNode');
            }
            my $inventoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            my $inventoryNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::InventoryData').jsget_INVENTORY);
            my $itemVector = $inventoryEntityInterface.getItems_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getTransformInfoInterface_0().getStoreName_0()));
            $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, $itemVector.size_0().toString_0()));
            my $size = $itemVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $itemInterface = $itemVector.get_1($index);
                if ((($itemInterface).defined)) {
                    my $node = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($itemInterface, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0()).toXmlNode_1($document);
                    $inventoryNode.appendChild_1($node);
                } else {
                    $!jf_logUtil.putF_3('Inventory', self, 'toXmlNode');
                }
            }
            }
            return $inventoryNode;
            CATCH { default {
                my $jcaughtN75539 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75539, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75539;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75539);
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
                my $jcaughtN76620 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76620, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76620;
            my $error = 'Failed to view Inventory';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76620);
                }
            } }
        }
    }
}


JR.register('views::generic::inventory::InventoryView', views::generic::inventory::InventoryView);

