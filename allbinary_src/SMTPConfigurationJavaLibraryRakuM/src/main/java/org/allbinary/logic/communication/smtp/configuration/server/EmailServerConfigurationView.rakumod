# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_EmailServerConfigurationView;

class org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_emailServerConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_EmailServerConfigurationView or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_EmailServerConfigurationView;
        $jci_EmailServerConfigurationView = True;
    }

    method initFields_EmailServerConfigurationView() {
        self;
    }
    multi method jinit_EmailServerConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_EmailServerConfigurationView();
        my $childNodeList = $node.getChildNodes_0();
        my $server = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_SERVER, $childNodeList);
        my $accountName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_ACCOUNT, $childNodeList);
        my $password = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_PASSWORD, $childNodeList);
        $!jf_emailServerConfigurationInterface = JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration').new.jinit_EmailServerConfiguration_3($accountName, $password, $server);
        self;
    }
    multi method jinit_EmailServerConfigurationView_1($emailServerConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_EmailServerConfigurationView();
        $!jf_emailServerConfigurationInterface = $emailServerConfigurationInterface;
        self;
    }
    method getEmailConfigurationInterface_0() {
        return $!jf_emailServerConfigurationInterface;
    }
    method toXmlNode_1($document is copy) {
        my $emailConfigurationMapping = JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping').new.jinit_EmailServerConfigurationMapping_1($!jf_emailServerConfigurationInterface);
        my $hashMap = $emailConfigurationMapping.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView', org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView);

