# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::listings::InventoryViewSearchInterface;
my $jci_InventorySearch;

class views::generic::inventory::InventorySearch is java::lang::Object does views::admin::inventory::listings::InventoryViewSearchInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_searchRequest is rw = Any;

    submethod TWEAK() { $jci_InventorySearch or views::generic::inventory::InventorySearch.jclinit; }

    method jclinit() {
        return if $jci_InventorySearch;
        $jci_InventorySearch = True;
    }

    method initFields_InventorySearch() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_InventorySearch_1($searchRequest is copy) {
        self.jinit_Object_0();
        self.initFields_InventorySearch();
        $!jf_searchRequest = $searchRequest;
        self;
    }
    method searchSingleStaticPage_0() {
        {
            my $storeFront = $!jf_searchRequest.getStoreFront_0();
            my $searchParams = $!jf_searchRequest.getParams_0();
            my $columnValueHashMap = $searchParams.get_0();
            my $file = JR.c('org::allbinary::data::tables::staticpages::StaticPagesEntity').new.jinit_StaticPagesEntity_0().getFile_2($storeFront.getName_0(), JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2('-', JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).all_1($columnValueHashMap.get_1($!jf_basicItemData.jf_KEYWORDS)));
            if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($file)) {
                return Any;
            } else {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1($storeFront.getCurrentHostName_0());
                $stringBuffer.append_1($storeFront.getCurrentHostNamePath_0());
                $stringBuffer.append_1($storeFront.getStaticPath_0());
                $stringBuffer.append_1($file);
                $stringBuffer.append_1($!jf_searchRequest.getParams_0().getEndPage_0());
                $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
                $stringBuffer.append_1(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_DEFAULT);
                my $filePath = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE, '%20').all_1($stringBuffer.toString_0());
                return $filePath;
            }
            CATCH { default {
                my $jcaughtN74793 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74793, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74793;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'searchSingleStaticPage', $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Failed retrieve Single Product Page Static'));
                } else {
                    JR.throw($jcaughtN74793);
                }
            } }
        }
    }
    method searchSingleDynamicPage_0() {
        {
            my $str = self.search_0();
            return $str[$!jf_searchRequest.getParams_0().getStartPageInt_0().intValue_0()];
            CATCH { default {
                my $jcaughtN75827 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75827, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75827;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'searchSingleDynamicPage', $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Failed retrieve Single Product Page Dynamically'));
                } else {
                    JR.throw($jcaughtN75827);
                }
            } }
        }
    }
    method search_0() {
        my $abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        my $inventorySearchUtil = JR.c('views::generic::inventory::InventorySearchUtil').getInstance_0();
        my $vector = $inventorySearchUtil.getBasicItemIdColumn_1($!jf_searchRequest);
        return $inventorySearchUtil.search_3($abeClientInformation, $!jf_searchRequest, $vector);
    }
    method getProduct_1($product is copy) {
        my $abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        return JR.c('views::generic::inventory::InventorySearchProductUtil').getInstance_0().getProduct_3($abeClientInformation, $!jf_searchRequest, $product);
    }
}


JR.register('views::generic::inventory::InventorySearch', views::generic::inventory::InventorySearch);

