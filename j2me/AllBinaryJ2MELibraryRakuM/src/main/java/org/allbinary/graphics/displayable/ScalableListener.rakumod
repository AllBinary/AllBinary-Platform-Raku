# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScalableListener;

role org::allbinary::graphics::displayable::ScalableListener {
}

class org::allbinary::graphics::displayable::ScalableListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ScalableListener;
        $jci_ScalableListener = True;
    }
    
    
    
    
}


JR.register('org::allbinary::graphics::displayable::ScalableListener', org::allbinary::graphics::displayable::ScalableListener);
JR.register('org::allbinary::graphics::displayable::ScalableListener_jstatics', org::allbinary::graphics::displayable::ScalableListener_jstatics);
#jdeclare: getRatio_1 getLeft_1 getTop_1 scale_1

