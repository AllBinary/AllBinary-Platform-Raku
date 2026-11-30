# Generated Code Do Not Modify
# package org.allbinary.business.category.store
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryAbstractFactory;
need org::allbinary::business::category::CategoryFactoryInterface;
my $jci_StoreCategoryFactory;

class org::allbinary::business::category::store::StoreCategoryFactory is org::allbinary::business::category::CategoryAbstractFactory does org::allbinary::business::category::CategoryFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_StoreCategoryFactory or org::allbinary::business::category::store::StoreCategoryFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreCategoryFactory;
        $jci_StoreCategoryFactory = True;
        org::allbinary::business::category::CategoryAbstractFactory.jclinit;
    }

    method initFields_StoreCategoryFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreCategoryFactory_1($transformInfoInterface is copy) {
        self.jinit_CategoryAbstractFactory_0();
        self.initFields_StoreCategoryFactory();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)');
        }
        $!jf_transformInfoInterface = $transformInfoInterface;
        self;
    }
    method getRootInstance_0() {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory').new.jinit_RootStoreCategoryPropertiesFactory_1($!jf_transformInfoInterface);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_1($categoryPropertiesFactoryInterface);
            CATCH { default {
                my $jcaughtN70951 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70951, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70951;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getInstance(String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70951);
                }
            } }
        }
    }
    method getRootInstance_1($categoryPath is copy) {
        {
            my $level = JR.c('org::allbinary::business::category::CategoryUtil').getPathLevel_1($categoryPath);
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory').new.jinit_RootStoreCategoryPropertiesFactory_2($!jf_transformInfoInterface, $categoryPath);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_2($categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN71260 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71260, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71260;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getInstance(String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71260);
                }
            } }
        }
    }
    method getRootInstanceFromNode_1($node is copy) {
        {
            my $categoryPropertiesFactoryInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory').new.jinit_RootStoreCategoryPropertiesFactory_2($!jf_transformInfoInterface, $node);
            my $categoryPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(JR.c('org::allbinary::business::category::CategoryUtil').getNameFromNode_1($node), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $level = JR.c('org::allbinary::business::category::CategoryUtil').getPathLevel_1($categoryPath);
            return JR.c('org::allbinary::business::category::Category').new.jinit_Category_2($categoryPropertiesFactoryInterface, $level);
            CATCH { default {
                my $jcaughtN71652 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71652, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71652;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getInstance(String, int)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71652);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::category::store::StoreCategoryFactory', org::allbinary::business::category::store::StoreCategoryFactory);

