# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailEventHandlerUtil;
my $jsf_EmailEventHandlerUtil__instance = Any;

class org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EmailEventHandlerUtil or org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil.jclinit; }

    method jclinit() {
        return if $jci_EmailEventHandlerUtil;
        $jci_EmailEventHandlerUtil = True;
        $jsf_EmailEventHandlerUtil__instance = JR.c('org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil').new.jinit_EmailEventHandlerUtil_0();
    }
    method jsget_instance() is rw { $jci_EmailEventHandlerUtil or org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil.jclinit; $jsf_EmailEventHandlerUtil__instance }

    method initFields_EmailEventHandlerUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_EmailEventHandlerUtil or org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil.jclinit;
        return $jsf_EmailEventHandlerUtil__instance;
    }
    method jinit_EmailEventHandlerUtil_0() {
        self.jinit_Object_0();
        self.initFields_EmailEventHandlerUtil();
        self;
    }
    method getEventHandler_3($abeClientInformation is copy, $userEmailEventNameData is copy, $userVector is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Returning UserEmailEventHandler for ');
            $stringBuffer.appendint_1($userVector.size_0());
            $stringBuffer.append_1(' users.');
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'getEventHandler');
        }
        my $userEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler').new.jinit_UserEmailEventHandler_0();
        $userEmailEventHandler.addListener_1(JR.c('org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule').new.jinit_LogUserEmailEventListenerModule_0());
        my $size = $userVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userInterface = $userVector.get_1($index);
            my $vector = JR.c('org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil').getUserEmailEventListenerVector_3($abeClientInformation, $userEmailEventNameData, $userInterface);
            $userEmailEventHandler.addListener_1($vector);
        }
        }
        return $userEmailEventHandler;
    }
    method getUserEmailEventListenerVector_3($abeClientInformation is copy, $userEmailEventNameData is copy, $userInterface is copy) {
        $jci_EmailEventHandlerUtil or org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil.jclinit;
        my $userConfigurationInterface = $userInterface.getUserConfigurationInterface_0();
        my $userEmailConfigurationInterface = $userConfigurationInterface.getUserEmailConfigurationInterface_0();
        my $userEmailEventsConfigurationInterface = $userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0();
        my $userEmailEventListenerInterface = $userEmailEventsConfigurationInterface.getEventListener_3($abeClientInformation, $userEmailEventNameData, $userInterface);
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($userEmailEventListenerInterface);
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil', org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil);

