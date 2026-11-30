# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UserConfigurationView;

class org::allbinary::business::user::modules::configuration::UserConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_userConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserConfigurationView or org::allbinary::business::user::modules::configuration::UserConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_UserConfigurationView;
        $jci_UserConfigurationView = True;
    }

    method initFields_UserConfigurationView() {
        self;
    }
    multi method jinit_UserConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_UserConfigurationView();
        $!jf_userConfigurationInterface = JR.c('org::allbinary::business::user::modules::configuration::UserConfiguration').new.jinit_UserConfiguration_0();
        my $childNodeList = $node.getChildNodes_0();
        my $emailConfigurationNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData').jsget_NAME, $childNodeList);
        my $userEmailConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView').new.jinit_UserEmailConfigurationView_1($emailConfigurationNode);
        my $userEmailConfigurationInterface = $userEmailConfigurationView.getEmailConfigurationInterface_0();
        $!jf_userConfigurationInterface.setUserEmailConfigurationInterface_1($userEmailConfigurationInterface);
        my $timeCreatedNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED, $childNodeList);
        my $timeCreatedView = JR.c('org::allbinary::business::time::created::TimeCreatedView').new.jinit_TimeCreatedView_1($timeCreatedNode);
        $!jf_userConfigurationInterface.setTimeCreated_1($timeCreatedView.getTimeCreated_0());
        my $timeLastModifiedNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $childNodeList);
        my $timeLastModifiedView = JR.c('org::allbinary::business::time::modified::TimeLastModifiedView').new.jinit_TimeLastModifiedView_1($timeLastModifiedNode);
        $!jf_userConfigurationInterface.setTimeLastModified_1($timeLastModifiedView.getTimeLastModified_0());
        self;
    }
    multi method jinit_UserConfigurationView_1($userConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_UserConfigurationView();
        $!jf_userConfigurationInterface = $userConfigurationInterface;
        self;
    }
    method getUserConfigurationInterface_0() {
        return $!jf_userConfigurationInterface;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationData').jsget_NAME);
        my $userEmailConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView').new.jinit_UserEmailConfigurationView_1($!jf_userConfigurationInterface.getUserEmailConfigurationInterface_0());
        $node.appendChild_1($userEmailConfigurationView.toXmlNode_1($document));
        my $timeCreatedView = JR.c('org::allbinary::business::time::created::TimeCreatedView').new.jinit_TimeCreatedView_1($!jf_userConfigurationInterface.getTimeCreated_0());
        $node.appendChild_1($timeCreatedView.toXmlNode_1($document));
        my $timeLastModifiedView = JR.c('org::allbinary::business::time::modified::TimeLastModifiedView').new.jinit_TimeLastModifiedView_1($!jf_userConfigurationInterface.getTimeLastModified_0());
        $node.appendChild_1($timeLastModifiedView.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::business::user::modules::configuration::UserConfigurationView', org::allbinary::business::user::modules::configuration::UserConfigurationView);

