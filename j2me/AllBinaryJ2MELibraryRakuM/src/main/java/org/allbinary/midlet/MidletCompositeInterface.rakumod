# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_MidletCompositeInterface;

role org::allbinary::midlet::MidletCompositeInterface {
}

class org::allbinary::midlet::MidletCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MidletCompositeInterface;
        $jci_MidletCompositeInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::midlet::MidletCompositeInterface', org::allbinary::midlet::MidletCompositeInterface);
JR.register('org::allbinary::midlet::MidletCompositeInterface_jstatics', org::allbinary::midlet::MidletCompositeInterface_jstatics);
#jdeclare: setMidlet_1 getMidlet_0 getDisplayable_0

