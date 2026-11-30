# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_RawKeyEventListener;

role org::allbinary::game::input::event::RawKeyEventListener {
}

class org::allbinary::game::input::event::RawKeyEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_RawKeyEventListener;
        $jci_RawKeyEventListener = True;
    }
    
}


JR.register('org::allbinary::game::input::event::RawKeyEventListener', org::allbinary::game::input::event::RawKeyEventListener);
JR.register('org::allbinary::game::input::event::RawKeyEventListener_jstatics', org::allbinary::game::input::event::RawKeyEventListener_jstatics);
#jdeclare: onEventRaw_3

