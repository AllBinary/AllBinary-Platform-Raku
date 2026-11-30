# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryFactoryInterface;
my $jci_CategoryAbstractFactory;

class org::allbinary::business::category::CategoryAbstractFactory is java::lang::Object does org::allbinary::business::category::CategoryFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_CategoryAbstractFactory or org::allbinary::business::category::CategoryAbstractFactory.jclinit; }

    method jclinit() {
        return if $jci_CategoryAbstractFactory;
        $jci_CategoryAbstractFactory = True;
    }

    method initFields_CategoryAbstractFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CategoryAbstractFactory_0() {
        self.jinit_Object_0();
        self.initFields_CategoryAbstractFactory();
        self;
    }
    method getRootInstance_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRootInstance_1($categoryAbPath is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getRootInstanceFromNode_1($node is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    multi method getInstance_1($categoryName is copy where { !.defined || $_ ~~ Str }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getInstance(String)');
            }
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryName);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_1($categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN70409 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70409, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70409;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70409);
                }
            } }
        }
    }
    multi method getInstance_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $categoryName is copy where { !.defined || $_ ~~ Str }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getInstance(CategoryInterface, CategoryInterface, String)');
            }
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryName);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN70849 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70849, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70849;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70849);
                }
            } }
        }
    }
    multi method getInstance_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getInstance(Node)');
            }
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($node);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_1($categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN71339 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71339, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71339;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(Node, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71339);
                }
            } }
        }
    }
    multi method getInstance_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getInstance(CategoryInterface, CategoryInterface, Node)');
            }
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($node);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN71775 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71775, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71775;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71775);
                }
            } }
        }
    }
    multi method getInstance_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getInstance(CategoryInterface, CategoryInterface, HashMap)');
            }
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactory').new.jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN72262 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72262, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72262;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72262);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::category::CategoryAbstractFactory', org::allbinary::business::category::CategoryAbstractFactory);

