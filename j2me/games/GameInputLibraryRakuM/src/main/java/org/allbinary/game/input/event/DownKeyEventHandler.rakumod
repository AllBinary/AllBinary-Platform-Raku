# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::event::DownKeyEventHandlerBase;
my $jci_DownKeyEventHandler;
my $jsf_DownKeyEventHandler__instance = Any;
my $jsf_DownKeyEventHandler__instanceArray = Any;

class org::allbinary::game::input::event::DownKeyEventHandler is org::allbinary::game::input::event::DownKeyEventHandlerBase {
    has $.jf_playerInputIdFactory is rw = Any;

    submethod TWEAK() { $jci_DownKeyEventHandler or org::allbinary::game::input::event::DownKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_DownKeyEventHandler;
        $jci_DownKeyEventHandler = True;
        org::allbinary::game::input::event::DownKeyEventHandlerBase.jclinit;
        $jsf_DownKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::DownKeyEventHandler').new.jinit_DownKeyEventHandler_0();
        $jsf_DownKeyEventHandler__instanceArray = [JR.c('org::allbinary::game::input::event::DownKeyEventHandlerBase').new.jinit_DownKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownKeyEventHandlerBase').new.jinit_DownKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownKeyEventHandlerBase').new.jinit_DownKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownKeyEventHandlerBase').new.jinit_DownKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownKeyEventHandlerBase').new.jinit_DownKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownKeyEventHandlerBase').new.jinit_DownKeyEventHandlerBase_0(),];
    }
    method jsget_instance() is rw { $jci_DownKeyEventHandler or org::allbinary::game::input::event::DownKeyEventHandler.jclinit; $jsf_DownKeyEventHandler__instance }
    method jsget_instanceArray() is rw { $jci_DownKeyEventHandler or org::allbinary::game::input::event::DownKeyEventHandler.jclinit; $jsf_DownKeyEventHandler__instanceArray }

    method initFields_DownKeyEventHandler() {
        $!jf_playerInputIdFactory = JR.c('org::allbinary::game::input::LocalPlayerInputIdFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_DownKeyEventHandler or org::allbinary::game::input::event::DownKeyEventHandler.jclinit;
        return $jsf_DownKeyEventHandler__instance;
    }
    method getInstanceForDevice_1($deviceId is copy) {
        my $playerInputId = $!jf_playerInputIdFactory.getPlayerForDevice_1($deviceId);
        return $jsf_DownKeyEventHandler__instanceArray[$playerInputId];
    }
    method getInstanceForPlayer_1($playerInputId is copy) {
        return $jsf_DownKeyEventHandler__instanceArray[$playerInputId];
    }
    method jinit_DownKeyEventHandler_0() {
        self.jinit_DownKeyEventHandlerBase_0();
        self.initFields_DownKeyEventHandler();
        self;
    }
    method removeAllListeners_0() {
        self.org::allbinary::game::input::event::DownKeyEventHandlerBase::removeAllListeners_0();
        {
            my $index = JR.i32($jsf_DownKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_DownKeyEventHandler__instanceArray[$index].removeAllListeners_0();
        }
        }
    }
    method removeListenerSingleThreaded_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::DownKeyEventHandlerBase::removeListenerSingleThreaded_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_DownKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_DownKeyEventHandler__instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface);
        }
        }
    }
    method removeListener_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::DownKeyEventHandlerBase::removeListener_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_DownKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_DownKeyEventHandler__instanceArray[$index].removeListener_1($eventListenerInterface);
        }
        }
    }
}


JR.register('org::allbinary::game::input::event::DownKeyEventHandler', org::allbinary::game::input::event::DownKeyEventHandler);

