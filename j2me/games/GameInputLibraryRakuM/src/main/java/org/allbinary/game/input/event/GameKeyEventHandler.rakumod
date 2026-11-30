# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyEventHandler;
my $jsf_GameKeyEventHandler__instance = Any;

class org::allbinary::game::input::event::GameKeyEventHandler is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_pressGameKeyEventHandler is rw = Any;
    has $.jf_upGameKeyEventHandler is rw = Any;
    has $.jf_downGameKeyEventHandler is rw = Any;

    submethod TWEAK() { $jci_GameKeyEventHandler or org::allbinary::game::input::event::GameKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GameKeyEventHandler;
        $jci_GameKeyEventHandler = True;
        $jsf_GameKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::GameKeyEventHandler').new.jinit_GameKeyEventHandler_0();
    }
    method jsget_instance() is rw { $jci_GameKeyEventHandler or org::allbinary::game::input::event::GameKeyEventHandler.jclinit; $jsf_GameKeyEventHandler__instance }

    method initFields_GameKeyEventHandler() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_pressGameKeyEventHandler = JR.c('org::allbinary::game::input::event::PressGameKeyEventHandler').getInstance_0();
        $!jf_upGameKeyEventHandler = JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0();
        $!jf_downGameKeyEventHandler = JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').getInstance_0();
        self;
    }

    method jinit_GameKeyEventHandler_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_GameKeyEventHandler or org::allbinary::game::input::event::GameKeyEventHandler.jclinit;
        return $jsf_GameKeyEventHandler__instance;
    }
    method removeAllListeners_0() {
        $!jf_pressGameKeyEventHandler.removeAllListeners_0();
        $!jf_upGameKeyEventHandler.removeAllListeners_0();
        $!jf_downGameKeyEventHandler.removeAllListeners_0();
    }
    method addListenerForPlayer_2($eventListenerInterface is copy, $playerInputId is copy) {
        $!jf_logUtil.putF_3($eventListenerInterface.toString_0(), self, $!jf_commonStrings.jf_ADD_LISTENER);
        $!jf_pressGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface);
        $!jf_upGameKeyEventHandler.getInstanceForPlayer_1($playerInputId).addListenerSingleThreaded_1($eventListenerInterface);
        $!jf_downGameKeyEventHandler.getInstanceForPlayer_1($playerInputId).addListenerSingleThreaded_1($eventListenerInterface);
    }
    method addListener_1($eventListenerInterface is copy) {
        $!jf_logUtil.putF_3($eventListenerInterface.toString_0(), self, $!jf_commonStrings.jf_ADD_LISTENER);
        $!jf_pressGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface);
        $!jf_upGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface);
        $!jf_downGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface);
    }
    method removeListener_1($eventListenerInterface is copy) {
        $!jf_logUtil.putF_3($eventListenerInterface.toString_0(), self, $!jf_commonStrings.jf_REMOVE_LISTENER);
        $!jf_pressGameKeyEventHandler.removeListenerSingleThreaded_1($eventListenerInterface);
        $!jf_upGameKeyEventHandler.removeListenerSingleThreaded_1($eventListenerInterface);
        $!jf_downGameKeyEventHandler.removeListenerSingleThreaded_1($eventListenerInterface);
    }
}


JR.register('org::allbinary::game::input::event::GameKeyEventHandler', org::allbinary::game::input::event::GameKeyEventHandler);

