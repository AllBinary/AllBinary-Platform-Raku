# Generated Code Do Not Modify
# package views.admin.inventory.listings
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::listings::ProductListingInterface;
my $jci_ProductListing;

class views::admin::inventory::listings::ProductListing is java::lang::Object does views::admin::inventory::listings::ProductListingInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_directory is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_storeFronts is rw = Any;
    has $.jf_staticPages is rw = Any;
    has $.jf_inventory is rw = Any;
    has $.jf_searchRequest is rw = Any;
    has $.jf_INVENTORY is rw = Any;

    submethod TWEAK() { $jci_ProductListing or views::admin::inventory::listings::ProductListing.jclinit; }

    method jclinit() {
        return if $jci_ProductListing;
        $jci_ProductListing = True;
    }

    method initFields_ProductListing() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_INVENTORY = '.InventoryView';
        self;
    }
    method jinit_ProductListing_1($searchRequest is copy) {
        self.jinit_Object_0();
        self.initFields_ProductListing();
        $!jf_searchRequest = $searchRequest;
        $!jf_storeFronts = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity').new.jinit_StoreFrontsEntity_0();
        $!jf_staticPages = JR.c('org::allbinary::data::tables::staticpages::StaticPagesEntity').new.jinit_StaticPagesEntity_0();
        $!jf_inventory = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity').new.jinit_InventoryEntity_0();
        self;
    }
    method getHashSet_1($storeFront is copy) {
        my $inventoryColumnUtil = JR.c('views::generic::inventory::InventoryColumnUtil').getInstance_0();
        my $keywords = $inventoryColumnUtil.getColumnWhereLike_3($!jf_inventory, $storeFront.getCategoryPath_0(), $!jf_basicItemData.jf_KEYWORDS);
        my $subStoreVector = $storeFront.getSubStores_0();
        my $size = $subStoreVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $subStore = $subStoreVector.get_1($index);
            my $substoreKeywords = $inventoryColumnUtil.getColumnWhereLike_3($!jf_inventory, (JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR) ~ JR.s($subStore)), $!jf_basicItemData.jf_CATEGORY);
            $keywords.addAllList_1($substoreKeywords);
        }
        }
        my $uniqueTokens = JR.c('org::allbinary::logic::string::tokens::UniqueTokens').new.jinit_UniqueTokens_0();
        my $keywordHashSet = $uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens_1($keywords);
        return $keywordHashSet;
    }
    method savePage_2($file is copy, $data is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STATICPAGEGENERATIONLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Creating File: ') ~ JR.s($file)), self, 'generateAll()');
        }
        my $newFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($file);
        if ($newFile.exists_0()) {
            $newFile.delete_0();
        }
        $newFile.createNewFile_0();
        if ($newFile.exists_0()) {
            my $idOutData = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($newFile);
            $idOutData.writeBytes_1($data);
            $idOutData.flush_0();
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($idOutData);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STATICPAGEGENERATIONLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('Wrote Total Bytes: ') ~ JR.str($newFile.length_0())), self, 'generateAll()');
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Could Not Create: ') ~ JR.s($file))));
        }
    }
    method create_4($keywordData is copy, $keywordFilenameHashMap is copy, $vector is copy, $staticPath is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $hashMap = JR.c('org::allbinary::logic::string::SpecialCharacterUtil').getHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $pageName = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_1($hashMap).all_1($keywordData);
        my $searchParams = $!jf_searchRequest.getParams_0();
        $searchParams.add_2($!jf_basicItemData.jf_KEYWORDS, $keywordData);
        $searchParams.setStartPage_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_searchRequest.setParams_1($searchParams);
        $!jf_searchRequest.setFileBaseName_1($pageName);
        my $abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        my $inventorySearchUtil = JR.c('views::generic::inventory::InventorySearchUtil').getInstance_0();
        my $productListingPages = $inventorySearchUtil.search_3($abeClientInformation, $!jf_searchRequest, $vector);
        {
            my $index = 0;
            loop (; ($index < $productListingPages.elems); JR.inc('INT', $index, 1)) {
            if ((!($productListingPages[$index]).defined)) {
                last;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STATICPAGEGENERATIONLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('Saving Listing: ') ~ JR.str($index)), self, 'generateAll()');
            }
            my $indexStr = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if (($index > 0)) {
                $indexStr = $index.toString_0();
            }
            $keywordFilenameHashMap.put_2($keywordData, (JR.s($pageName) ~ JR.s($indexStr)));
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($staticPath.toString_0());
            $stringBuffer.append_1($pageName);
            $stringBuffer.append_1($indexStr);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_DEFAULT);
            my $file = $stringBuffer.toString_0();
            if ((!$!jf_directory.create_1($staticPath))) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Could Not Create Directory: ') ~ JR.str($staticPath))));
            }
            self.savePage_2($file, $productListingPages[$index]);
        }
        }
    }
    method addStaticPageInfoToDatabase_2($storeFront is copy, $keywordFilenameHashMap is copy) {
        my $keywordHashSet = $keywordFilenameHashMap.keySet_0();
        my $keywordArray = $keywordHashSet.toArray_0();
        my $size = $keywordArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $insertVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $keywordData = $keywordArray[$index];
            my $fileName = $keywordFilenameHashMap.get_1($keywordData);
            $insertVector.add_1($storeFront.getName_0());
            $insertVector.add_1($keywordData);
            $insertVector.add_1($fileName);
            $!jf_staticPages.insert_1($insertVector);
        }
        }
    }
    method generateAll_0() {
        {
            my $storeFront = $!jf_searchRequest.getStoreFront_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $stringBuffer.append_1($storeFront.getName_0());
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
            $stringBuffer.append_1($storeFront.getStaticPath_0());
            my $staticPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STATICPAGEGENERATIONLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('Store Static Pages Path: ') ~ JR.str($staticPath)), self, 'generateAll()');
            }
            my $keywordHashSet = self.getHashSet_1($storeFront);
            my $keywordArray = $keywordHashSet.toArray_0();
            my $size = $keywordArray.elems;
            my $keywordFilenameHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            if (($size == 0)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1('Products For ');
                $stringBuffer.append_1($storeFront.getName_0());
                $stringBuffer.append_1(' Store Not Found');
                return $stringBuffer.toString_0();
            }
            my $inventorySearchUtil = JR.c('views::generic::inventory::InventorySearchUtil').getInstance_0();
            my $vector = $inventorySearchUtil.getBasicItemIdColumn_1($!jf_searchRequest);
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $keywordData = $keywordArray[$index];
                if (($keywordData.length_0() > 1)) {
                    self.create_4($keywordData, $keywordFilenameHashMap, $vector, $staticPath);
                }
            }
            }
            self.addStaticPageInfoToDatabase_2($storeFront, $keywordFilenameHashMap);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('Static Files Generated Successfully For ');
            $stringBuffer.append_1($storeFront.getName_0());
            $stringBuffer.append_1(' it used packages ');
            $stringBuffer.append_1($storeFront.getPackageLocation_0());
            $stringBuffer.append_1($!jf_INVENTORY);
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN82636 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82636, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82636;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN82636);
                }
            } }
        }
    }
    method generateAll_1($storeName is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((($storeName).defined)) {
                if (($storeName.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_GENERATEALLSTORES) != 0)) {
                    $!jf_searchRequest.setStoreFront_1($!jf_storeFronts.getStoreFrontInterface_1($storeName));
                    $stringBuffer.append_1(self.generateAll_0());
                    $stringBuffer.append_1('<br />');
                } else {
                    my $storeFrontVector = $!jf_storeFronts.getStoreFrontNames_0();
                    my $size = $storeFrontVector.size_0();
                    {
                        my $index = 0;
                        loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                        $storeName = $storeFrontVector.get_1($index);
                        $!jf_searchRequest.setStoreFront_1($!jf_storeFronts.getStoreFrontInterface_1($storeName));
                        $stringBuffer.append_1(self.generateAll_0());
                        $stringBuffer.append_1('<br />');
                    }
                    }
                }
            } else {
                return 'Generation Failed No Store Specified<br/>';
            }
            $stringBuffer.append_1('All Static Pages Generated<br/>');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN84195 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84195, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84195;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN84195);
                }
            } }
        }
    }
}


JR.register('views::admin::inventory::listings::ProductListing', views::admin::inventory::listings::ProductListing);

