# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UserEmailEventConfigurationView;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_userEmailEventConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventConfigurationView or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventConfigurationView;
        $jci_UserEmailEventConfigurationView = True;
    }

    method initFields_UserEmailEventConfigurationView() {
        self;
    }
    multi method jinit_UserEmailEventConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventConfigurationView();
        my $childNodeList = $node.getChildNodes_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $name = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME, $childNodeList);
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME, $name);
        my $eventListenerClassPath = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_LISTENER_CLASSPATH, $childNodeList);
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_LISTENER_CLASSPATH, $eventListenerClassPath);
        self.setUserEmailEventConfigurationInterface_1(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration').new.jinit_UserEmailEventConfiguration_1($hashMap));
        self;
    }
    multi method jinit_UserEmailEventConfigurationView_1($userEmailEventConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventConfigurationView();
        self.setUserEmailEventConfigurationInterface_1($userEmailEventConfigurationInterface);
        self;
    }
    method toXmlNode_1($document is copy) {
        my $userEmailEventConfigurationMapping = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping').new.jinit_UserEmailEventConfigurationMapping_1(self.getUserEmailEventConfigurationInterface_0());
        my $hashMap = $userEmailEventConfigurationMapping.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME, $hashMap);
        return $node;
    }
    method getUserEmailEventConfigurationInterface_0() {
        return $!jf_userEmailEventConfigurationInterface;
    }
    method setUserEmailEventConfigurationInterface_1($userEmailEventConfigurationInterface is copy) {
        $!jf_userEmailEventConfigurationInterface = $userEmailEventConfigurationInterface;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView);

