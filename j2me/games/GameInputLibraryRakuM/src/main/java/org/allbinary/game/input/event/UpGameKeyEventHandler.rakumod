# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::event::UpGameKeyEventHandlerBase;
my $jci_UpGameKeyEventHandler;
my $jsf_UpGameKeyEventHandler__instance = Any;
my $jsf_UpGameKeyEventHandler__instanceArray = Any;

class org::allbinary::game::input::event::UpGameKeyEventHandler is org::allbinary::game::input::event::UpGameKeyEventHandlerBase {
    has $.jf_playerInputIdFactory is rw = Any;

    submethod TWEAK() { $jci_UpGameKeyEventHandler or org::allbinary::game::input::event::UpGameKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_UpGameKeyEventHandler;
        $jci_UpGameKeyEventHandler = True;
        org::allbinary::game::input::event::UpGameKeyEventHandlerBase.jclinit;
        $jsf_UpGameKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').new.jinit_UpGameKeyEventHandler_0();
        $jsf_UpGameKeyEventHandler__instanceArray = [JR.c('org::allbinary::game::input::event::UpGameKeyEventHandlerBase').new.jinit_UpGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpGameKeyEventHandlerBase').new.jinit_UpGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpGameKeyEventHandlerBase').new.jinit_UpGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpGameKeyEventHandlerBase').new.jinit_UpGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpGameKeyEventHandlerBase').new.jinit_UpGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::UpGameKeyEventHandlerBase').new.jinit_UpGameKeyEventHandlerBase_0(),];
    }
    method jsget_instance() is rw { $jci_UpGameKeyEventHandler or org::allbinary::game::input::event::UpGameKeyEventHandler.jclinit; $jsf_UpGameKeyEventHandler__instance }
    method jsget_instanceArray() is rw { $jci_UpGameKeyEventHandler or org::allbinary::game::input::event::UpGameKeyEventHandler.jclinit; $jsf_UpGameKeyEventHandler__instanceArray }

    method initFields_UpGameKeyEventHandler() {
        $!jf_playerInputIdFactory = JR.c('org::allbinary::game::input::LocalPlayerInputIdFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_UpGameKeyEventHandler or org::allbinary::game::input::event::UpGameKeyEventHandler.jclinit;
        return $jsf_UpGameKeyEventHandler__instance;
    }
    method getInstanceForDevice_1($deviceId is copy) {
        my $playerInputId = $!jf_playerInputIdFactory.getPlayerForDevice_1($deviceId);
        return $jsf_UpGameKeyEventHandler__instanceArray[$playerInputId];
    }
    method getInstanceForPlayer_1($playerInputId is copy) {
        return $jsf_UpGameKeyEventHandler__instanceArray[$playerInputId];
    }
    method jinit_UpGameKeyEventHandler_0() {
        self.jinit_UpGameKeyEventHandlerBase_0();
        self.initFields_UpGameKeyEventHandler();
        self;
    }
    method removeAllListeners_0() {
        self.org::allbinary::game::input::event::UpGameKeyEventHandlerBase::removeAllListeners_0();
        {
            my $index = JR.i32($jsf_UpGameKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_UpGameKeyEventHandler__instanceArray[$index].removeAllListeners_0();
        }
        }
    }
    method removeListenerSingleThreaded_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::UpGameKeyEventHandlerBase::removeListenerSingleThreaded_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_UpGameKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_UpGameKeyEventHandler__instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface);
        }
        }
    }
    method removeListener_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::UpGameKeyEventHandlerBase::removeListener_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_UpGameKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_UpGameKeyEventHandler__instanceArray[$index].removeListener_1($eventListenerInterface);
        }
        }
    }
}


JR.register('org::allbinary::game::input::event::UpGameKeyEventHandler', org::allbinary::game::input::event::UpGameKeyEventHandler);

