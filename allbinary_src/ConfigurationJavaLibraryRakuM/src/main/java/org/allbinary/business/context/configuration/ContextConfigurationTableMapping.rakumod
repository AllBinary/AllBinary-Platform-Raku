# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_ContextConfigurationTableMapping;

class org::allbinary::business::context::configuration::ContextConfigurationTableMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_contextConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_ContextConfigurationTableMapping or org::allbinary::business::context::configuration::ContextConfigurationTableMapping.jclinit; }

    method jclinit() {
        return if $jci_ContextConfigurationTableMapping;
        $jci_ContextConfigurationTableMapping = True;
    }

    method initFields_ContextConfigurationTableMapping() {
        self;
    }
    method jinit_ContextConfigurationTableMapping_1($contextConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationTableMapping();
        $!jf_contextConfigurationInterface = $contextConfigurationInterface;
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').getInstance_0().jf_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        return $vector;
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationTableMapping', org::allbinary::business::context::configuration::ContextConfigurationTableMapping);

