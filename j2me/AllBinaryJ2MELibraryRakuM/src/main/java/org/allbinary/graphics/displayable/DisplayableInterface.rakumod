# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_DisplayableInterface;

role org::allbinary::graphics::displayable::DisplayableInterface {
}

class org::allbinary::graphics::displayable::DisplayableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DisplayableInterface;
        $jci_DisplayableInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::graphics::displayable::DisplayableInterface', org::allbinary::graphics::displayable::DisplayableInterface);
JR.register('org::allbinary::graphics::displayable::DisplayableInterface_jstatics', org::allbinary::graphics::displayable::DisplayableInterface_jstatics);
#jdeclare: addCommand_1 getHeight_0 getWidth_0 removeCommand_1 setCommandListener_1

