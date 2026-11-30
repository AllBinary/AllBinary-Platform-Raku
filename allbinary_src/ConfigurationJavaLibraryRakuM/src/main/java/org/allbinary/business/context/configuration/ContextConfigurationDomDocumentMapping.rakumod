# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface;
my $jci_ContextConfigurationDomDocumentMapping;

class org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping is java::lang::Object does org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface {
    has $.jf_contextConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_ContextConfigurationDomDocumentMapping or org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping.jclinit; }

    method jclinit() {
        return if $jci_ContextConfigurationDomDocumentMapping;
        $jci_ContextConfigurationDomDocumentMapping = True;
    }

    method initFields_ContextConfigurationDomDocumentMapping() {
        self;
    }
    method jinit_ContextConfigurationDomDocumentMapping_1($contextConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationDomDocumentMapping();
        $!jf_contextConfigurationInterface = $contextConfigurationInterface;
        self;
    }
    method toXmlDoc_0() {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $node = JR.c('org::allbinary::business::context::configuration::ContextConfigurationView').new.jinit_ContextConfigurationView_1($!jf_contextConfigurationInterface).toXmlNode_1($document);
        $document.appendChild_1($node);
        return $document;
    }
    method toDomDocumentString_0() {
        return JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.toXmlDoc_0());
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping', org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping);

