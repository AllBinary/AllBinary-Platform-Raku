# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::GameAdStateBase;
need org::allbinary::input::event::VirtualKeyboardEventListenerInterface;
my $jci_GameAdState;

class org::allbinary::game::GameAdState is org::allbinary::business::advertisement::GameAdStateBase does org::allbinary::input::event::VirtualKeyboardEventListenerInterface {

    submethod TWEAK() { $jci_GameAdState or org::allbinary::game::GameAdState.jclinit; }

    method jclinit() {
        return if $jci_GameAdState;
        $jci_GameAdState = True;
        org::allbinary::business::advertisement::GameAdStateBase.jclinit;
    }

    method initFields_GameAdState() {
        self;
    }
    method jinit_GameAdState_1($adConfiguration is copy) {
        self.jinit_GameAdStateBase_1($adConfiguration);
        self.initFields_GameAdState();
        JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').getInstance_0().addListenerInterface_1(self);
        self;
    }
    method onVirtualKeyboardEvent_1($virtualKeyboardEvent is copy) {
    }
    method onEvent_1($eventObject is copy) {
        self.org::allbinary::business::advertisement::GameAdStateBase::onEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::GameAdState', org::allbinary::game::GameAdState);

