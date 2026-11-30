# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_ContextConfigurationInterfaceFactory;
my $jsf_ContextConfigurationInterfaceFactory__instance = Any;

class org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_ContextConfigurationInterfaceFactory or org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_ContextConfigurationInterfaceFactory;
        $jci_ContextConfigurationInterfaceFactory = True;
        $jsf_ContextConfigurationInterfaceFactory__instance = JR.c('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory').new.jinit_ContextConfigurationInterfaceFactory_0();
    }
    method jsget_instance() is rw { $jci_ContextConfigurationInterfaceFactory or org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory.jclinit; $jsf_ContextConfigurationInterfaceFactory__instance }

    method initFields_ContextConfigurationInterfaceFactory() {
        self;
    }
    method getInstance_0() {
        $jci_ContextConfigurationInterfaceFactory or org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory.jclinit;
        return $jsf_ContextConfigurationInterfaceFactory__instance;
    }
    method jinit_ContextConfigurationInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationInterfaceFactory();
        self;
    }
    multi method getInstance_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        my $contextConfigurationData = JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').getInstance_0();
        my $contextConfigurationNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($contextConfigurationData.jf_NAME, $document.getChildNodes_0());
        return JR.c('org::allbinary::business::context::configuration::ContextConfigurationView').new.jinit_ContextConfigurationView_1($contextConfigurationNode).getContextConfigurationInterface_0();
    }
    multi method getInstance_1($contextName is copy where { !.defined || $_ ~~ Str }) {
        my $abPath = JR.c('org::allbinary::business::context::configuration::ContextConfigurationPathUtil').getAbPath_1($contextName);
        my $contextConfigurationData = JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').getInstance_0();
        my $documentString = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2($contextConfigurationData.jf_UNCRYPTED_EXTENSION, $contextConfigurationData.jf_ENCRYPTED_EXTENSION).get_1($abPath);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($documentString);
        return self.getInstance_1($document);
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory', org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory);

