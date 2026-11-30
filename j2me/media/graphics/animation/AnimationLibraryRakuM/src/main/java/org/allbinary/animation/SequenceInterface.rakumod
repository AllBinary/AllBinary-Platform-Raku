# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_SequenceInterface;

role org::allbinary::animation::SequenceInterface {
}

class org::allbinary::animation::SequenceInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SequenceInterface;
        $jci_SequenceInterface = True;
    }
    
    
}


JR.register('org::allbinary::animation::SequenceInterface', org::allbinary::animation::SequenceInterface);
JR.register('org::allbinary::animation::SequenceInterface_jstatics', org::allbinary::animation::SequenceInterface_jstatics);
#jdeclare: setSequence_1 getSequence_0

