# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface;
my $jci_RootStoreCategoryPropertiesFactory;

class org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory is java::lang::Object does org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_categoryPropertiesInterface is rw = Any;

    submethod TWEAK() { $jci_RootStoreCategoryPropertiesFactory or org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory.jclinit; }

    method jclinit() {
        return if $jci_RootStoreCategoryPropertiesFactory;
        $jci_RootStoreCategoryPropertiesFactory = True;
    }

    method initFields_RootStoreCategoryPropertiesFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_RootStoreCategoryPropertiesFactory_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties').new.jinit_RootStoreCategoryProperties_1($transformInfoInterface);
        self;
    }
    multi method jinit_RootStoreCategoryPropertiesFactory_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $abPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties').new.jinit_RootStoreCategoryProperties_2($transformInfoInterface, $abPath);
        self;
    }
    multi method jinit_RootStoreCategoryPropertiesFactory_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties').new.jinit_RootStoreCategoryProperties_2($transformInfoInterface, $node);
        self;
    }
    multi method jinit_RootStoreCategoryPropertiesFactory_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties').new.jinit_RootStoreCategoryProperties_2($transformInfoInterface, $categoryPropertiesHashMap);
        self;
    }
    method getInstance_0() {
        {
            return $!jf_categoryPropertiesInterface;
            CATCH { default {
                my $jcaughtN70464 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70464, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70464;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70464);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory', org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory);

