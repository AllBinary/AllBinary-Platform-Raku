# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UserEmailEventsConfigurationView;

class org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_userEmailEventsConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_UserEmailEventsConfigurationView or org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_UserEmailEventsConfigurationView;
        $jci_UserEmailEventsConfigurationView = True;
    }

    method initFields_UserEmailEventsConfigurationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    multi method jinit_UserEmailEventsConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventsConfigurationView();
        $!jf_userEmailEventsConfigurationInterface = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration').new.jinit_UserEmailEventsConfiguration_0();
        my $childNodeList = $node.getChildNodes_0();
        my $emailEventConfigurationNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodesNoThrow_2(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData').jsget_NAME, $childNodeList);
        my $size = $emailEventConfigurationNodeVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userEmailConfigurationNode = $emailEventConfigurationNodeVector.get_1($index);
            my $userEmailEventConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView').new.jinit_UserEmailEventConfigurationView_1($userEmailConfigurationNode);
            $!jf_userEmailEventsConfigurationInterface.addUserEmailEventConfiguration_1($userEmailEventConfigurationView.getUserEmailEventConfigurationInterface_0());
        }
        }
        self;
    }
    multi method jinit_UserEmailEventsConfigurationView_1($userEmailEventsConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_UserEmailEventsConfigurationView();
        $!jf_userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface;
        self;
    }
    method getUserEmailEventsConfigurationInterface_0() {
        return $!jf_userEmailEventsConfigurationInterface;
    }
    method toXmlNode_1($document is copy) {
        my $userEmailConfigurationMapping = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping').new.jinit_UserEmailEventsConfigurationMapping_1($!jf_userEmailEventsConfigurationInterface);
        my $node = $document.createElement_1(JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData').jsget_NAME);
        my $emailEventHashMap = self.getUserEmailEventsConfigurationInterface_0().getEventConfigurationHashMap_0();
        my $set = $emailEventHashMap.keySet_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Number Of Email Events Specified in file: ') ~ JR.str($set.size_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        my $eventNameArray = $set.toArray_0();
        my $size = $eventNameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $eventName = $eventNameArray[$index];
            my $userEmailEventsConfigurationInterface = $emailEventHashMap.get_1($eventName);
            my $userEmailEventConfigurationView = JR.c('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView').new.jinit_UserEmailEventConfigurationView_1($userEmailEventsConfigurationInterface);
            $node.appendChild_1($userEmailEventConfigurationView.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView', org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView);

