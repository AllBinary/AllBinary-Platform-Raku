# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryFactoryInterface;
my $jci_StoreThemeCategoryFactory;

class org::allbinary::business::category::store::theme::StoreThemeCategoryFactory is java::lang::Object does org::allbinary::business::category::CategoryFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_StoreThemeCategoryFactory or org::allbinary::business::category::store::theme::StoreThemeCategoryFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreThemeCategoryFactory;
        $jci_StoreThemeCategoryFactory = True;
    }

    method initFields_StoreThemeCategoryFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_StoreThemeCategoryFactory_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_StoreThemeCategoryFactory();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)');
        }
        $!jf_transformInfoInterface = $transformInfoInterface;
        self;
    }
    method getRootInstance_0() {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory').new.jinit_RootStoreThemeCategoryPropertiesFactory_1($!jf_transformInfoInterface);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_3($!jf_transformInfoInterface, $categoryPropertiesFactoryInterface, 0);
            CATCH { default {
                my $jcaughtN71164 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71164, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71164;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getRootInstance()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71164);
                }
            } }
        }
    }
    method getRootInstance_1($categoryAbPath is copy) {
        {
            my $level = JR.c('org::allbinary::business::category::CategoryUtil').getPathLevel_1($categoryAbPath);
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory').new.jinit_RootStoreThemeCategoryPropertiesFactory_2($!jf_transformInfoInterface, $categoryAbPath);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_3($!jf_transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN71488 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71488, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71488;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getRootInstance(String)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71488);
                }
            } }
        }
    }
    method getRootInstanceFromNode_1($node is copy) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory').new.jinit_RootStoreThemeCategoryPropertiesFactory_2($!jf_transformInfoInterface, $node);
            my $categoryPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(JR.c('org::allbinary::business::category::CategoryUtil').getNameFromNode_1($node), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $level = JR.c('org::allbinary::business::category::CategoryUtil').getPathLevel_1($categoryPath);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_4($!jf_transformInfoInterface, $node, $categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN71894 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71894, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71894;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getRootInstance(node)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71894);
                }
            } }
        }
    }
    multi method getInstance_2($categoryPath is copy where { !.defined || $_ ~~ Str }, Int $level is copy) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryPath);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_3($!jf_transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN72397 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72397, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72397;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72397);
                }
            } }
        }
    }
    multi method getInstance_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $categoryPath is copy where { !.defined || $_ ~~ Str }) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryPath);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_4($!jf_transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN72755 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72755, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72755;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72755);
                }
            } }
        }
    }
    multi method getInstance_2($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }, Int $level is copy) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($node);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_3($!jf_transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN73139 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73139, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73139;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(Node, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73139);
                }
            } }
        }
    }
    multi method getInstance_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($node);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_4($!jf_transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN73493 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73493, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73493;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73493);
                }
            } }
        }
    }
    multi method getInstance_2($categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, Int $level is copy) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_3($!jf_transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN73873 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73873, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73873;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(HashMap)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73873);
                }
            } }
        }
    }
    multi method getInstance_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return JR.c('org::allbinary::business::category::store::theme::StoreThemeCategory').new.jinit_StoreThemeCategory_4($!jf_transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN74231 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74231, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74231;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN74231);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryFactory', org::allbinary::business::category::store::theme::StoreThemeCategoryFactory);

