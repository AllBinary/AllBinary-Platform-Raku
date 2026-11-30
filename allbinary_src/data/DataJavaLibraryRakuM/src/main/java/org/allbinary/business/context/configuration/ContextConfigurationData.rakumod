# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_ContextConfigurationData;
my $jsf_ContextConfigurationData__instance = Any;

class org::allbinary::business::context::configuration::ContextConfigurationData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_UNCRYPTED_EXTENSION is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_ContextConfigurationData or org::allbinary::business::context::configuration::ContextConfigurationData.jclinit; }

    method jclinit() {
        return if $jci_ContextConfigurationData;
        $jci_ContextConfigurationData = True;
        $jsf_ContextConfigurationData__instance = JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').new.jinit_ContextConfigurationData_0();
    }
    method jsget_instance() is rw { $jci_ContextConfigurationData or org::allbinary::business::context::configuration::ContextConfigurationData.jclinit; $jsf_ContextConfigurationData__instance }

    method initFields_ContextConfigurationData() {
        $!jf_NAME = 'CONTEXT_CONFIGURATION_NAME';
        $!jf_UNCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_UNCRYPTED_EXTENSION;
        $!jf_ENCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_ENCRYPTED_EXTENSION;
        self;
    }
    method getInstance_0() {
        $jci_ContextConfigurationData or org::allbinary::business::context::configuration::ContextConfigurationData.jclinit;
        return $jsf_ContextConfigurationData__instance;
    }
    method jinit_ContextConfigurationData_0() {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationData();
        self;
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationData', org::allbinary::business::context::configuration::ContextConfigurationData);

