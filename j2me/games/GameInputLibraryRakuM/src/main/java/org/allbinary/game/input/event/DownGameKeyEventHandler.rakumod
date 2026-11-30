# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::event::DownGameKeyEventHandlerBase;
my $jci_DownGameKeyEventHandler;
my $jsf_DownGameKeyEventHandler__instance = Any;
my $jsf_DownGameKeyEventHandler__instanceArray = Any;

class org::allbinary::game::input::event::DownGameKeyEventHandler is org::allbinary::game::input::event::DownGameKeyEventHandlerBase {
    has $.jf_playerInputIdFactory is rw = Any;

    submethod TWEAK() { $jci_DownGameKeyEventHandler or org::allbinary::game::input::event::DownGameKeyEventHandler.jclinit; }

    method jclinit() {
        return if $jci_DownGameKeyEventHandler;
        $jci_DownGameKeyEventHandler = True;
        org::allbinary::game::input::event::DownGameKeyEventHandlerBase.jclinit;
        $jsf_DownGameKeyEventHandler__instance = JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').new.jinit_DownGameKeyEventHandler_0();
        $jsf_DownGameKeyEventHandler__instanceArray = [JR.c('org::allbinary::game::input::event::DownGameKeyEventHandlerBase').new.jinit_DownGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownGameKeyEventHandlerBase').new.jinit_DownGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownGameKeyEventHandlerBase').new.jinit_DownGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownGameKeyEventHandlerBase').new.jinit_DownGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownGameKeyEventHandlerBase').new.jinit_DownGameKeyEventHandlerBase_0(), JR.c('org::allbinary::game::input::event::DownGameKeyEventHandlerBase').new.jinit_DownGameKeyEventHandlerBase_0(),];
    }
    method jsget_instance() is rw { $jci_DownGameKeyEventHandler or org::allbinary::game::input::event::DownGameKeyEventHandler.jclinit; $jsf_DownGameKeyEventHandler__instance }
    method jsget_instanceArray() is rw { $jci_DownGameKeyEventHandler or org::allbinary::game::input::event::DownGameKeyEventHandler.jclinit; $jsf_DownGameKeyEventHandler__instanceArray }

    method initFields_DownGameKeyEventHandler() {
        $!jf_playerInputIdFactory = JR.c('org::allbinary::game::input::LocalPlayerInputIdFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_DownGameKeyEventHandler or org::allbinary::game::input::event::DownGameKeyEventHandler.jclinit;
        return $jsf_DownGameKeyEventHandler__instance;
    }
    method getInstanceForDevice_1($deviceId is copy) {
        my $playerInputId = $!jf_playerInputIdFactory.getPlayerForDevice_1($deviceId);
        return $jsf_DownGameKeyEventHandler__instanceArray[$playerInputId];
    }
    method getInstanceForPlayer_1($playerInputId is copy) {
        return $jsf_DownGameKeyEventHandler__instanceArray[$playerInputId];
    }
    method jinit_DownGameKeyEventHandler_0() {
        self.jinit_DownGameKeyEventHandlerBase_0();
        self.initFields_DownGameKeyEventHandler();
        self;
    }
    method removeAllListeners_0() {
        self.org::allbinary::game::input::event::DownGameKeyEventHandlerBase::removeAllListeners_0();
        {
            my $index = JR.i32($jsf_DownGameKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_DownGameKeyEventHandler__instanceArray[$index].removeAllListeners_0();
        }
        }
    }
    method removeListenerSingleThreaded_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::DownGameKeyEventHandlerBase::removeListenerSingleThreaded_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_DownGameKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_DownGameKeyEventHandler__instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface);
        }
        }
    }
    method removeListener_1($eventListenerInterface is copy) {
        self.org::allbinary::game::input::event::DownGameKeyEventHandlerBase::removeListener_1($eventListenerInterface);
        {
            my $index = JR.i32($jsf_DownGameKeyEventHandler__instanceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $jsf_DownGameKeyEventHandler__instanceArray[$index].removeListener_1($eventListenerInterface);
        }
        }
    }
}


JR.register('org::allbinary::game::input::event::DownGameKeyEventHandler', org::allbinary::game::input::event::DownGameKeyEventHandler);

