# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameKeyEventSourceInterface;
my $jci_MenuListener;

role org::allbinary::game::displayable::canvas::MenuListener does org::allbinary::game::input::GameKeyEventSourceInterface {
}

class org::allbinary::game::displayable::canvas::MenuListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MenuListener;
        $jci_MenuListener = True;
    }
    
    
}


JR.register('org::allbinary::game::displayable::canvas::MenuListener', org::allbinary::game::displayable::canvas::MenuListener);
JR.register('org::allbinary::game::displayable::canvas::MenuListener_jstatics', org::allbinary::game::displayable::canvas::MenuListener_jstatics);
#jdeclare: open_0 close_0

