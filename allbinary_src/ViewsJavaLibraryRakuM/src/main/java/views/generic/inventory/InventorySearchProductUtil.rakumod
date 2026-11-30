# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventorySearchProductUtil;
my $jsf_InventorySearchProductUtil__instance = Any;

class views::generic::inventory::InventorySearchProductUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_ITEM_NOT_FOUND is rw = Any;

    submethod TWEAK() { $jci_InventorySearchProductUtil or views::generic::inventory::InventorySearchProductUtil.jclinit; }

    method jclinit() {
        return if $jci_InventorySearchProductUtil;
        $jci_InventorySearchProductUtil = True;
        $jsf_InventorySearchProductUtil__instance = JR.c('views::generic::inventory::InventorySearchProductUtil').new.jinit_InventorySearchProductUtil_0();
    }
    method jsget_instance() is rw { $jci_InventorySearchProductUtil or views::generic::inventory::InventorySearchProductUtil.jclinit; $jsf_InventorySearchProductUtil__instance }

    method initFields_InventorySearchProductUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_ITEM_NOT_FOUND = 'Item Not Found.';
        self;
    }

    method jinit_InventorySearchProductUtil_0() {
        self.jinit_Object_0();
        self.initFields_InventorySearchProductUtil();
        self;
    }
    method getInstance_0() {
        $jci_InventorySearchProductUtil or views::generic::inventory::InventorySearchProductUtil.jclinit;
        return $jsf_InventorySearchProductUtil__instance;
    }
    method getProduct_3($abeClientInformation is copy, $searchRequest is copy, $product is copy) {
        {
            my $inventoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            my $itemInterface = $inventoryEntityInterface.getItem_1($product);
            if ((($itemInterface).defined)) {
                my $viewDocumentInterface = JR.c('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory').getInstance_1($searchRequest);
                $viewDocumentInterface.getBaseNode_0().appendChild_1(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($itemInterface, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0()).toXmlNode_1($viewDocumentInterface.getDoc_0()));
                my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($viewDocumentInterface.getDoc_0());
                my $outputStr = JR.c('org::allbinary::logic::visual::transform::StoreTransformer').new.jinit_StoreTransformer_2($abeClientInformation, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch').new.jinit_TransformInfoHttpSearch_1($searchRequest)).translate_1($success);
                return $outputStr;
            } else {
                return $!jf_ITEM_NOT_FOUND;
            }
            CATCH { default {
                my $jcaughtN75707 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75707, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75707;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'getProduct', $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Failed to getProduct'));
                } else {
                    JR.throw($jcaughtN75707);
                }
            } }
        }
    }
}


JR.register('views::generic::inventory::InventorySearchProductUtil', views::generic::inventory::InventorySearchProductUtil);

