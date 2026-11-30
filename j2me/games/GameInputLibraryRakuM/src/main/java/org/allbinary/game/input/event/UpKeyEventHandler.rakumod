# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::event::UpKeyEventHandlerBase;
my $jci_UpKeyEventHandler;
my $jsf_UpKeyEventHandler__instance = Any;
my $jsf_UpKeyEventHandler__instanceArray = Any;

class org::allbinary::game::input::event::UpKeyEventHandler is org::allbinary::game::input::event::UpKeyEventHandlerBase {
    has $.jf_playerInputIdFactory is rw = Any;

    submethod TWEAK() { $jci_UpKeyEventHandler or org::allbinary::game::input::event::UpKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_UpKeyEventHandler;
        $jci_UpKeyEventHandler = True;
        org::allbinary::game::input::event::UpKeyEventHandlerBase.jclinit;
        $jsf_UpKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::UpKeyEventHandler').new.jinit_UpKeyEventHandler_0();
        $jsf_UpKeyEventHandler__instanceArray = [JR.c('org::allbinary::game::input::event::UpKeyEventHandlerBase').new.jinit_UpKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpKeyEventHandlerBase').new.jinit_UpKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpKeyEventHandlerBase').new.jinit_UpKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpKeyEventHandlerBase').new.jinit_UpKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpKeyEventHandlerBase').new.jinit_UpKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpKeyEventHandlerBase').new.jinit_UpKeyEventHandlerBase_0(),];
    }
    method jsget_instance() is rw { $jci_UpKeyEventHandler or org::allbinary::game::input::event::UpKeyEventHandler.jclinit; $jsf_UpKeyEventHandler__instance }
    method jsget_instanceArray() is rw { $jci_UpKeyEventHandler or org::allbinary::game::input::event::UpKeyEventHandler.jclinit; $jsf_UpKeyEventHandler__instanceArray }

    method initFields_UpKeyEventHandler() {
        $!jf_playerInputIdFactory = JR.c('org::allbinary::game::input::LocalPlayerInputIdFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_UpKeyEventHandler or org::allbinary::game::input::event::UpKeyEventHandler.jclinit;
        return $jsf_UpKeyEventHandler__instance;
    }
    method getInstanceForDevice_1($deviceId is copy) {
        my $playerInputId = $!jf_playerInputIdFactory.getPlayerForDevice_1($deviceId);
        return $jsf_UpKeyEventHandler__instanceArray[$playerInputId];
    }
    method getInstanceForPlayer_1($playerInputId is copy) {
        return $jsf_UpKeyEventHandler__instanceArray[$playerInputId];
    }
    method jinit_UpKeyEventHandler_0() {
        self.jinit_UpKeyEventHandlerBase_0();
        self.initFields_UpKeyEventHandler();
        self;
    }
    method removeAllListeners_0() {
        self.org::allbinary::game::input::event::UpKeyEventHandlerBase::removeAllListeners_0();
        {
            my $index = JR.i32($jsf_UpKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_UpKeyEventHandler__instanceArray[$index].removeAllListeners_0();
        }
        }
    }
    method removeListenerSingleThreaded_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::UpKeyEventHandlerBase::removeListenerSingleThreaded_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_UpKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_UpKeyEventHandler__instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface);
        }
        }
    }
    method removeListener_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::UpKeyEventHandlerBase::removeListener_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_UpKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_UpKeyEventHandler__instanceArray[$index].removeListener_1($eventListenerInterface);
        }
        }
    }
}


JR.register('org::allbinary::game::input::event::UpKeyEventHandler', org::allbinary::game::input::event::UpKeyEventHandler);

