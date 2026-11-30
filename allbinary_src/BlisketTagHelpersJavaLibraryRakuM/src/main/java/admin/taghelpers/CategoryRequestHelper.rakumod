# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_CategoryRequestHelper;
my $jsf_CategoryRequestHelper__categoryRequest = Any;

class admin::taghelpers::CategoryRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_categoryLoaderInterface is rw = Any;
    has $.jf_categoryInterface is rw = Any;
    has $.jf_childCategoryInterface is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_CategoryRequestHelper or admin::taghelpers::CategoryRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_CategoryRequestHelper;
        $jci_CategoryRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
        $jsf_CategoryRequestHelper__categoryRequest = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('<').append_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_REQUEST).append_1('>').toString_0();
    }
    method jsget_categoryRequest() is rw { $jci_CategoryRequestHelper or admin::taghelpers::CategoryRequestHelper.jclinit; $jsf_CategoryRequestHelper__categoryRequest }

    method initFields_CategoryRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CategoryRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_CategoryRequestHelper();
        {
            $!jf_request = $pageContext.getRequest_0();
            $!jf_pageContext = $pageContext;
            $!jf_hashMap = $hashMap;
            self.getXmlData_0();
            CATCH { default {
                my $jcaughtN73336 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73336, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73336;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'CategoryRequestHelper()', $e);
            }
                } else {
                    JR.throw($jcaughtN73336);
                }
            } }
        }
        self;
    }
    method getXmlData_0() {
        {
            my $map = $!jf_request.getParameterMap_0();
            my $categoryData = JR.c('org::allbinary::business::category::CategoryData').getInstance_0();
            my $keys = $map.keySet_0();
            my $keyArray = $keys.toArray_0();
            my $size = $keyArray.elems;
            if (($size > 0)) {
                my $xmlRequest = $keyArray[0];
                my $index = 1;
                while ((($index < $size) && (!$xmlRequest.startsWith_1($jsf_CategoryRequestHelper__categoryRequest)))) {
                    $xmlRequest = $keyArray[$index];
                    if ($xmlRequest.startsWith_1($jsf_CategoryRequestHelper__categoryRequest)) {
                        last;
                    }
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_logUtil.putF_3($xmlRequest, self, 'getXmlData()');
                }
                my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($xmlRequest);
                my $requestNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($categoryData.jf_REQUEST, $document.getChildNodes_0());
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document), self, 'getXmlData()');
                }
                self.setCategoryLoader_1($requestNode);
                my $parentCategoryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($categoryData.jf_PARENT, $requestNode.getChildNodes_0());
                my $categoryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($categoryData.jf_NAME, $parentCategoryNode.getChildNodes_0());
                $!jf_categoryInterface = JR.c('org::allbinary::business::category::store::StoreCategoryFactory').new.jinit_StoreCategoryFactory_1($!jf_transformInfoInterface).getRootInstanceFromNode_1($categoryNode);
                $!jf_categoryInterface = $!jf_categoryLoaderInterface.get_1($!jf_categoryInterface);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                    $!jf_categoryInterface.log_0();
                    $!jf_logUtil.putF_3('Loaded Parent Category', self, 'getXmlData()');
                }
                my $childCategoryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($categoryData.jf_NAME, $requestNode.getChildNodes_0());
                if ((($childCategoryNode).defined)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                        $!jf_logUtil.putF_3('Loading Child Category', self, 'getXmlData()');
                    }
                    $!jf_childCategoryInterface = JR.c('org::allbinary::business::category::store::StoreCategoryFactory').new.jinit_StoreCategoryFactory_1($!jf_transformInfoInterface).getInstance_1($childCategoryNode);
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                        $!jf_childCategoryInterface.log_0();
                        $!jf_logUtil.putF_3('Loaded Child Category', self, 'getXmlData()');
                    }
                } else {
                    $!jf_childCategoryInterface = $!jf_categoryInterface;
                }
            }
            CATCH { default {
                my $jcaughtN73801 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73801, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73801;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getXmlData()', $e);
            }
                } else {
                    JR.throw($jcaughtN73801);
                }
            } }
        }
    }
    method setCategoryLoader_1($requestNode is copy) {
        my $storeNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $requestNode.getChildNodes_0());
        if ((($storeNameNode).defined)) {
            my $storeName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($storeNameNode);
            if ((($storeName).defined)) {
                my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
                $!jf_transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoBasic').new.jinit_TransformInfoBasic_3($storeFrontInterface, $!jf_hashMap, $!jf_pageContext);
                if ((!($!jf_transformInfoInterface).defined)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('TransformInfo null'));
                }
                my $storeCategoryFactory = JR.c('org::allbinary::business::category::store::StoreCategoryFactory').new.jinit_StoreCategoryFactory_1($!jf_transformInfoInterface);
                $!jf_categoryLoaderInterface = JR.c('org::allbinary::data::tree::category::CategoryLoaderFactory').getInstance_1($storeCategoryFactory);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Store Name Error: ') ~ JR.s($storeName))));
            }
        }
    }
    method insert_0() {
        {
            my $success = 'Successfully Added the following to the Category table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('inserting', self, 'insert()');
            }
            $!jf_categoryLoaderInterface.insert_2($!jf_categoryInterface, $!jf_childCategoryInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN76333 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76333, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76333;
            my $error = 'Failed to add item to Category';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76333);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = (JR.s((JR.s((JR.s('Successfully Removed ') ~ JR.s(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME))) ~ JR.s('='))) ~ JR.str($!jf_childCategoryInterface.getPath_0()));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Deleting', self, 'delete()');
            }
            $!jf_categoryLoaderInterface.delete_2($!jf_categoryInterface, $!jf_childCategoryInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN76871 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76871, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76871;
            {
                my $error = (JR.s('Failed to remove category: ') ~ JR.str($!jf_childCategoryInterface.getPath_0()));
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                    $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
                }
                return $error;
                CATCH { default {
                    my $jcaughtN77246 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN77246, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN77246;
                my $error = 'Failed to remove category and show the path of the failed category';
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                    $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e2);
                }
                return $error;
                    } else {
                        JR.throw($jcaughtN77246);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN76871);
                }
            } }
        }
    }
    method viewCategory_0() {
        {
            my $document = JR.c('org::allbinary::business::category::CategoryComponent').new.jinit_CategoryComponent_1($!jf_childCategoryInterface).toXmlDoc_0();
            my $xmlString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($xmlString, self, 'viewCategory()');
            }
            return $xmlString;
            CATCH { default {
                my $jcaughtN77694 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77694, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77694;
            my $error = 'Failed to get Category';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'viewCategory()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN77694);
                }
            } }
        }
    }
    method viewCategories_0() {
        {
            my $success = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'viewCategories()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN78161 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78161, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78161;
            my $error = 'Failed to view Categories table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'viewCategories()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN78161);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'New Item Successfully added';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN78568 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78568, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78568;
            my $error = 'Failed to add Item';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN78568);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::CategoryRequestHelper', admin::taghelpers::CategoryRequestHelper);

