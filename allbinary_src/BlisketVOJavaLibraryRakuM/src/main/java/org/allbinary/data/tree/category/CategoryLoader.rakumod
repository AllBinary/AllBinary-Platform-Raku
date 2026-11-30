# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::category::CategoryModifierTree;
need org::allbinary::data::tree::category::CategoryLoaderInterface;
my $jci_CategoryLoader;

class org::allbinary::data::tree::category::CategoryLoader is org::allbinary::data::tree::category::CategoryModifierTree does org::allbinary::data::tree::category::CategoryLoaderInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CategoryLoader or org::allbinary::data::tree::category::CategoryLoader.jclinit; }

    method jclinit() {
        return if $jci_CategoryLoader;
        $jci_CategoryLoader = True;
        org::allbinary::data::tree::category::CategoryModifierTree.jclinit;
    }

    method initFields_CategoryLoader() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CategoryLoader_1($categoryFactoryInterface is copy) {
        self.jinit_CategoryModifierTree_1($categoryFactoryInterface);
        self.initFields_CategoryLoader();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)');
        }
        self;
    }
    method getDoc_1($categoryInterface is copy) {
        {
            if ((($categoryInterface.getProperties_0().getPath_1($categoryInterface.getHierarchy_0())).defined)) {
                if (($categoryInterface.getHierarchy_0().getLevel_0() == 1)) {
                    my $rootAbFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($categoryInterface.getRootFilePath_0());
                    if ((!$rootAbFile.isDirectory_0())) {
                        $rootAbFile.mkdirs_0();
                        if ((!$rootAbFile.isDirectory_0())) {
                            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Could Not Create Directory'));
                        }
                        self.save_1($categoryInterface);
                    }
                }
                my $fileAbPath = $categoryInterface.getFilePath_0();
                my $cryptFileReader = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ENCRYPTED_EXTENSION);
                my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($cryptFileReader.get_1($fileAbPath));
                return $document;
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Null Category'));
            }
            CATCH { default {
                my $jcaughtN71818 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71818, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71818;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                {
                    $categoryInterface.log_0();
                    CATCH { default {
                        my $jcaughtN72450 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN72450, JR.c('java::lang::Exception'))) {
                            my $e2 = $jcaughtN72450;
                    $!jf_logUtil.put_4('Could Not Log Category', self, 'getDoc', $e);
                        } else {
                            JR.throw($jcaughtN72450);
                        }
                    } }
                }
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'getDoc', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71818);
                }
            } }
        }
    }
    multi method get_1($categoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }) {
        {
            my $document = self.getDoc_1($categoryInterface);
            my $categoryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $document.getChildNodes_0());
            return self.addProperties_2($categoryInterface, $categoryNode.getChildNodes_0());
            CATCH { default {
                my $jcaughtN72707 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72707, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72707;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72707);
                }
            } }
        }
    }
    multi method get_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        {
            my $categoryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $document.getChildNodes_0());
            my $loadedCategoryInterface = self.jf_categoryFactoryInterface.getRootInstanceFromNode_1($categoryNode);
            return self.addProperties_2($loadedCategoryInterface, $categoryNode.getChildNodes_0());
            CATCH { default {
                my $jcaughtN73128 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73128, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73128;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73128);
                }
            } }
        }
    }
    multi method getAll_1($categoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }) {
        {
            my $document = self.getDoc_1($categoryInterface);
            return self.getAll_1($document);
            CATCH { default {
                my $jcaughtN73557 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73557, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73557;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73557);
                }
            } }
        }
    }
    multi method getAll_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        {
            my $categoryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $document.getChildNodes_0());
            my $loadedCategoryInterface = self.jf_categoryFactoryInterface.getRootInstanceFromNode_1($categoryNode);
            return self.addProperties_2($loadedCategoryInterface, $categoryNode.getChildNodes_0());
            CATCH { default {
                my $jcaughtN73876 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73876, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73876;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73876);
                }
            } }
        }
    }
    method getAll_2($parentCategoryInterface is copy, $categoryNodeList is copy) {
        {
            if ((($categoryNodeList).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $categoryNodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                    my $categoryNode = $categoryNodeList.item_1($index);
                    if (((($categoryNode).defined) && ($categoryNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME) == 0))) {
                        my $categoryInterface = self.jf_categoryFactoryInterface.getInstance_3($parentCategoryInterface.getHierarchy_0().getRoot_0(), $parentCategoryInterface, $categoryNode);
                        $parentCategoryInterface.addChild_1($categoryInterface);
                    }
                }
                }
            }
            return $parentCategoryInterface;
            CATCH { default {
                my $jcaughtN74305 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74305, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74305;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN74305);
                }
            } }
        }
    }
    method addProperties_2($loadedCategoryInterface is copy, $categoryNodeList is copy) {
        {
            if ((($categoryNodeList).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $categoryNodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                    my $categoryNode = $categoryNodeList.item_1($index);
                    if (((($categoryNode).defined) && ($categoryNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME) == 0))) {
                        my $categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::CategoryProperties').new.jinit_CategoryProperties_1($categoryNode);
                        $loadedCategoryInterface.addChildProperty_1($categoryPropertiesInterface);
                    }
                }
                }
            }
            return $loadedCategoryInterface;
            CATCH { default {
                my $jcaughtN74961 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74961, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74961;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN74961);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::category::CategoryLoader', org::allbinary::data::tree::category::CategoryLoader);

