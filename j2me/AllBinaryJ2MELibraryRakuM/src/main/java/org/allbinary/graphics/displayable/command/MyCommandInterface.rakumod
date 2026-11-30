# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.command
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyCommandInterface;

role org::allbinary::graphics::displayable::command::MyCommandInterface {
}

class org::allbinary::graphics::displayable::command::MyCommandInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MyCommandInterface;
        $jci_MyCommandInterface = True;
    }
    
    
}


JR.register('org::allbinary::graphics::displayable::command::MyCommandInterface', org::allbinary::graphics::displayable::command::MyCommandInterface);
JR.register('org::allbinary::graphics::displayable::command::MyCommandInterface_jstatics', org::allbinary::graphics::displayable::command::MyCommandInterface_jstatics);
#jdeclare: addCommand_1 removeAllCommands_0

