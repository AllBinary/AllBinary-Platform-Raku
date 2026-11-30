# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface;
my $jci_UserConfigurationDomDocumentMapping;

class org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping is java::lang::Object does org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface {
    has $.jf_userConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserConfigurationDomDocumentMapping or org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping.jclinit; }

    method jclinit() {
        return if $jci_UserConfigurationDomDocumentMapping;
        $jci_UserConfigurationDomDocumentMapping = True;
    }

    method initFields_UserConfigurationDomDocumentMapping() {
        self;
    }
    method jinit_UserConfigurationDomDocumentMapping_1($userConfigurationInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserConfigurationDomDocumentMapping();
        $!jf_userConfigurationInterface = $userConfigurationInterface;
        self;
    }
    method toXmlDoc_0() {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $node = JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationView').new.jinit_UserConfigurationView_1($!jf_userConfigurationInterface).toXmlNode_1($document);
        $document.appendChild_1($node);
        return $document;
    }
    method toDomDocumentString_0() {
        return JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.toXmlDoc_0());
    }
}


JR.register('org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping', org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping);

