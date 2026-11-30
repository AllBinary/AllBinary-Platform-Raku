# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UserEmailConfigurationView;

class org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_userEmailConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailConfigurationView or org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_UserEmailConfigurationView;
        $jci_UserEmailConfigurationView = True;
    }

    method initFields_UserEmailConfigurationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    multi method jinit_UserEmailConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_UserEmailConfigurationView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_userEmailConfigurationInterface = JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration').new.jinit_UserEmailConfiguration_0();
        my $childNodeList = $node.getChildNodes_0();
        my $userEmailEventsConfigurationNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData').jsget_NAME, $childNodeList);
        my $userEmailEventsConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView').new.jinit_UserEmailEventsConfigurationView_1($userEmailEventsConfigurationNode);
        $!jf_userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface_1($userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface_0());
        self;
    }
    multi method jinit_UserEmailConfigurationView_1($userEmailConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_UserEmailConfigurationView();
        $!jf_userEmailConfigurationInterface = $userEmailConfigurationInterface;
        self;
    }
    method getEmailConfigurationInterface_0() {
        return $!jf_userEmailConfigurationInterface;
    }
    method toXmlNode_1($document is copy) {
        my $emailConfigurationMapping = JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping').new.jinit_UserEmailConfigurationMapping_1($!jf_userEmailConfigurationInterface);
        my $hashMap = $emailConfigurationMapping.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData').jsget_NAME, $hashMap);
        my $userEmailConfigurationInterface = self.getEmailConfigurationInterface_0();
        my $userEmailEventsConfigurationInterface = $userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0();
        my $userEmailEventsConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView').new.jinit_UserEmailEventsConfigurationView_1($userEmailEventsConfigurationInterface);
        $node.appendChild_1($userEmailEventsConfigurationView.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView', org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView);

