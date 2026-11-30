# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameEventHandlerUtil;

class org::allbinary::game::displayable::canvas::GameEventHandlerUtil is java::lang::Object {

    submethod TWEAK() { $jci_GameEventHandlerUtil or org::allbinary::game::displayable::canvas::GameEventHandlerUtil.jclinit; }

    method jclinit() {
        return if $jci_GameEventHandlerUtil;
        $jci_GameEventHandlerUtil = True;
    }

    method initFields_GameEventHandlerUtil() {
        self;
    }

    method jinit_GameEventHandlerUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameEventHandlerUtil();
        self;
    }
    method removeAllListeners_0() {
        $jci_GameEventHandlerUtil or org::allbinary::game::displayable::canvas::GameEventHandlerUtil.jclinit;
        JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().removeAllListeners_0();
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().removeAllListeners_0();
        JR.c('org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory').getInstance_0().addListener_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameEventHandlerUtil', org::allbinary::game::displayable::canvas::GameEventHandlerUtil);

