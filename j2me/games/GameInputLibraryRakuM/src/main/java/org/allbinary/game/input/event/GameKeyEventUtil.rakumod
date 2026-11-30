# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyEventUtil;

class org::allbinary::game::input::event::GameKeyEventUtil is java::lang::Object {

    submethod TWEAK() { $jci_GameKeyEventUtil or org::allbinary::game::input::event::GameKeyEventUtil.jclinit; }

    method jclinit() {
        return if $jci_GameKeyEventUtil;
        $jci_GameKeyEventUtil = True;
    }

    method initFields_GameKeyEventUtil() {
        self;
    }
    method jinit_GameKeyEventUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyEventUtil();
        self;
    }
    method getKey_1($anyType is copy) {
        $jci_GameKeyEventUtil or org::allbinary::game::input::event::GameKeyEventUtil.jclinit;
        my $gameKeyEvent = $anyType;
        return $gameKeyEvent.getKey_0();
    }
}


JR.register('org::allbinary::game::input::event::GameKeyEventUtil', org::allbinary::game::input::event::GameKeyEventUtil);

