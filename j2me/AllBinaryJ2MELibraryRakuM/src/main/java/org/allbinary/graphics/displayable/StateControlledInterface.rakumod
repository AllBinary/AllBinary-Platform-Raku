# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_StateControlledInterface;

role org::allbinary::graphics::displayable::StateControlledInterface {
}

class org::allbinary::graphics::displayable::StateControlledInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StateControlledInterface;
        $jci_StateControlledInterface = True;
    }
    
}


JR.register('org::allbinary::graphics::displayable::StateControlledInterface', org::allbinary::graphics::displayable::StateControlledInterface);
JR.register('org::allbinary::graphics::displayable::StateControlledInterface_jstatics', org::allbinary::graphics::displayable::StateControlledInterface_jstatics);
#jdeclare: setState_1

