# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventorySearchUtil;
my $jsf_InventorySearchUtil__instance = Any;

class views::generic::inventory::InventorySearchUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonPhoneStrings is rw = Any;
    has $.jf_basicItemData is rw = Any;

    submethod TWEAK() { $jci_InventorySearchUtil or views::generic::inventory::InventorySearchUtil.jclinit; }

    method jclinit() {
        return if $jci_InventorySearchUtil;
        $jci_InventorySearchUtil = True;
        $jsf_InventorySearchUtil__instance = JR.c('views::generic::inventory::InventorySearchUtil').new.jinit_InventorySearchUtil_0();
    }
    method jsget_instance() is rw { $jci_InventorySearchUtil or views::generic::inventory::InventorySearchUtil.jclinit; $jsf_InventorySearchUtil__instance }

    method initFields_InventorySearchUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }

    method jinit_InventorySearchUtil_0() {
        self.jinit_Object_0();
        self.initFields_InventorySearchUtil();
        self;
    }
    method getInstance_0() {
        $jci_InventorySearchUtil or views::generic::inventory::InventorySearchUtil.jclinit;
        return $jsf_InventorySearchUtil__instance;
    }
    method getBasicItemIdColumn_1($searchRequest is copy) {
        my $inventoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
        my $storeFrontInterface = $searchRequest.getStoreFront_0();
        my $inventorySearchUtil = JR.c('views::generic::inventory::InventoryColumnUtil').getInstance_0();
        my $column = $inventorySearchUtil.getColumnWhereLike_3($inventoryEntityInterface, $storeFrontInterface.getCategoryPath_0(), $!jf_basicItemData.jf_ID);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Number Of Items Found: ') ~ JR.str($column.size_0())), self, 'search');
        }
        my $subStoreVector = $storeFrontInterface.getSubStores_0();
        my $size = $subStoreVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $subStore = $subStoreVector.get_1($index);
            my $substoreIdColumn = $inventorySearchUtil.getColumnWhereLike_3($inventoryEntityInterface, $subStore, $!jf_basicItemData.jf_ID);
            $column.addAllList_1($substoreIdColumn);
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Number Of Items Found Including SubStores: ') ~ JR.str($column.size_0())), self, 'search');
        }
        return $column;
    }
    method getNoResults_2($viewDocumentInterface is copy, $inventoryNode is copy) {
        $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_PAGES, $!jf_commonPhoneStrings.jf_ZERO));
        $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_ITEMS, $!jf_commonPhoneStrings.jf_ZERO));
        my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($viewDocumentInterface.getDoc_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('No Results Xml: ') ~ JR.s($success)), self, 'search');
        }
        return $success;
    }
    method search_3($abeClientInformation is copy, $searchRequest is copy, $column is copy) {
        {
            my $inventoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            my $searchParams = $searchRequest.getParams_0();
            my $startPage = $searchParams.getStartPageInt_0().intValue_0();
            my $endPage = $searchParams.getEndPageInt_0().intValue_0();
            my $pageLength = $searchParams.getLengthInt_0().intValue_0();
            my $savedPagesInRange = 0;
            my $columnValueHashMap = $searchParams.get_0();
            my $keyword = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2('-', JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).all_1($columnValueHashMap.get_1($!jf_basicItemData.jf_KEYWORDS));
            if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($keyword)) {
                return Any;
            }
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (($startPage >= 0)) {
                if (($pageLength == 0)) {
                    $pageLength = JR.c('org::allbinary::logic::control::search::SearchData').jsget_DEFAULT_PAGE_LENGTH;
                }
                my $MAXPAGES = 100;
                my $productListingPages = JR.newArray($MAXPAGES, Any);
                my $documents = JR.newArray($MAXPAGES, Any);
                my $inventoryNodes = JR.newArray($MAXPAGES, Any);
                $keyword = $keyword.toUpperCase_0();
                my $lastPage = JR.i32(-1);
                my $numberOfResultsOnCurrentPage = 0;
                my $numberOfResults = 0;
                my $viewDocumentInterface = JR.c('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory').getInstance_1($searchRequest);
                my $inventoryNode = $viewDocumentInterface.getDoc_0().createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::InventoryData').jsget_INVENTORY);
                $viewDocumentInterface.getBaseNode_0().appendChild_1($inventoryNode);
                $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE, $startPage.toString_0()));
                if ((($searchRequest.getFileBaseName_0()).defined)) {
                    $inventoryNode.appendChild_1($searchRequest.getFileBaseNameNode_1($viewDocumentInterface.getDoc_0()));
                }
                my $currentPage = JR.i32(-1);
                my $size = $column.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $product = JR.newString($column.get_1($index));
                    my $itemInterface = $inventoryEntityInterface.getItem_1($product);
                    my $keywords = $itemInterface.getKeywords_0();
                    $keywords = $keywords.toUpperCase_0();
                    if (($keywords.indexOf_1($keyword) != JR.i32(-1))) {
                        if (((JR.i32($currentPage + 1) >= $startPage) && (JR.i32($currentPage + 1) <= $endPage))) {
                            my $itemNode = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($itemInterface, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0()).toXmlNode_1($viewDocumentInterface.getDoc_0());
                            $itemNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_ITEMTOTALINBASKET, $!jf_commonPhoneStrings.jf_ONE));
                            $inventoryNode.appendChild_1($itemNode.cloneNode_1(True));
                        }
                        $currentPage = JR.i32((JR.idiv((JR.i32($numberOfResults + 1)), $pageLength)) - 1);
                        JR.inc('INT', $numberOfResultsOnCurrentPage, 1);
                        if (($lastPage < $currentPage)) {
                            if ((($currentPage >= $startPage) && ($currentPage <= $endPage))) {
                                $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, $numberOfResultsOnCurrentPage.toString_0()));
                                $documents[$currentPage] = $viewDocumentInterface.getDoc_0();
                                $inventoryNodes[$currentPage] = $inventoryNode;
                                JR.inc('INT', $savedPagesInRange, 1);
                                $viewDocumentInterface = JR.c('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory').getInstance_1($searchRequest);
                                $inventoryNode = $viewDocumentInterface.getDoc_0().createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::InventoryData').jsget_INVENTORY);
                                $viewDocumentInterface.getBaseNode_0().appendChild_1($inventoryNode);
                                $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE, JR.i32($currentPage + 1).toString_0()));
                                if ((($searchRequest.getFileBaseName_0()).defined)) {
                                    $inventoryNode.appendChild_1($searchRequest.getFileBaseNameNode_1($viewDocumentInterface.getDoc_0()));
                                }
                            }
                            $lastPage = $currentPage;
                            $numberOfResultsOnCurrentPage = 0;
                        }
                        JR.inc('INT', $numberOfResults, 1);
                        if (($lastPage >= JR.i32($MAXPAGES - 1))) {
                            last;
                        }
                    }
                }
                }
                if ((($numberOfResultsOnCurrentPage > 0) && (((JR.i32($currentPage + 1) >= $startPage) && (JR.i32($currentPage + 1) <= $endPage))))) {
                    $inventoryNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($viewDocumentInterface.getDoc_0(), JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, JR.i32($numberOfResultsOnCurrentPage - 1).toString_0()));
                    $documents[JR.i32($lastPage + 1)] = $viewDocumentInterface.getDoc_0();
                    $inventoryNodes[JR.i32($lastPage + 1)] = $inventoryNode;
                    JR.inc('INT', $savedPagesInRange, 1);
                }
                if (($numberOfResultsOnCurrentPage > 0)) {
                    JR.inc('INT', $lastPage, 1);
                }
                if (($endPage > JR.i32($MAXPAGES - 1))) {
                    $endPage = JR.i32($MAXPAGES - 1);
                }
                {
                    my $index = $startPage;
                    loop (; ($index <= $endPage); JR.inc('INT', $index, 1)) {
                    if (($index <= $lastPage)) {
                        my $tempDocument = $documents[$index];
                        $inventoryNodes[$index].appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($tempDocument, JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_PAGES, JR.i32($lastPage + 1).toString_0()));
                        $inventoryNodes[$index].appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($tempDocument, JR.c('org::allbinary::logic::control::search::SearchData').jsget_TOTAL_NUMBER_ITEMS, $numberOfResults.toString_0()));
                        {
                            my $pageIndex = 0;
                            loop (; ($pageIndex <= $lastPage); JR.inc('INT', $pageIndex, 1)) {
                            $stringBuffer.delete_2(0, $stringBuffer.length_0());
                            $stringBuffer.append_1($searchRequest.getFileBaseName_0());
                            if (($stringBuffer.length_0() > 0)) {
                                if (($pageIndex != 0)) {
                                    $stringBuffer.append_1(JR.c('java::lang::Integer').toString_1($pageIndex));
                                }
                                $inventoryNodes[$index].appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_4($tempDocument, JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE_INFO, JR.c('java::lang::Integer').toString_1($pageIndex), $stringBuffer.toString_0()));
                            } else {
                                $inventoryNodes[$index].appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_4($tempDocument, JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE_INFO, JR.c('java::lang::Integer').toString_1($pageIndex), JR.c('org::allbinary::logic::control::search::SearchData').jsget_SEARCH));
                            }
                        }
                        }
                        my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($tempDocument);
                        $productListingPages[$index] = JR.c('org::allbinary::logic::visual::transform::StoreTransformer').new.jinit_StoreTransformer_2($abeClientInformation, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch').new.jinit_TransformInfoHttpSearch_1($searchRequest)).translate_1($success);
                    }
                }
                }
                if (($savedPagesInRange == 0)) {
                    my $result = self.getNoResults_2($viewDocumentInterface, $inventoryNode);
                    $productListingPages[0] = JR.c('org::allbinary::logic::visual::transform::StoreTransformer').new.jinit_StoreTransformer_2($abeClientInformation, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch').new.jinit_TransformInfoHttpSearch_1($searchRequest)).translate_1($result);
                }
                return $productListingPages;
            } else {
                return Any;
            }
            CATCH { default {
                my $jcaughtN78946 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78946, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78946;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'search', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN78946);
                }
            } }
        }
    }
}


JR.register('views::generic::inventory::InventorySearchUtil', views::generic::inventory::InventorySearchUtil);

