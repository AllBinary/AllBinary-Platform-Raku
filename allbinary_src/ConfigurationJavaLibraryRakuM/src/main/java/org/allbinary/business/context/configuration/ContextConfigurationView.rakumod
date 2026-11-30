# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ContextConfigurationView;

class org::allbinary::business::context::configuration::ContextConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_contextConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_ContextConfigurationView or org::allbinary::business::context::configuration::ContextConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_ContextConfigurationView;
        $jci_ContextConfigurationView = True;
    }

    method initFields_ContextConfigurationView() {
        self;
    }
    multi method jinit_ContextConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationView();
        my $childNodeList = $node.getChildNodes_0();
        $!jf_contextConfigurationInterface = JR.c('org::allbinary::business::context::configuration::ContextConfiguration').new.jinit_ContextConfiguration_0();
        my $emailConfigurationNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_NAME, $childNodeList);
        my $emailServerConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView').new.jinit_EmailServerConfigurationView_1($emailConfigurationNode);
        $!jf_contextConfigurationInterface.setEmailServerConfigurationInterface_1($emailServerConfigurationView.getEmailConfigurationInterface_0());
        self;
    }
    multi method jinit_ContextConfigurationView_1($contextConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::context::configuration::ContextConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_ContextConfigurationView();
        $!jf_contextConfigurationInterface = $contextConfigurationInterface;
        self;
    }
    method getContextConfigurationInterface_0() {
        return $!jf_contextConfigurationInterface;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').getInstance_0().jf_NAME);
        my $emailServerConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView').new.jinit_EmailServerConfigurationView_1(self.getContextConfigurationInterface_0().getEmailServerConfigurationInterface_0());
        $node.appendChild_1($emailServerConfigurationView.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfigurationView', org::allbinary::business::context::configuration::ContextConfigurationView);

