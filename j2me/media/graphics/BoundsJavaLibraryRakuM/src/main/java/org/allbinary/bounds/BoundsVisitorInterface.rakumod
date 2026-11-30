# Generated Code Do Not Modify
# package org.allbinary.bounds
use v6.d;
need JR;
need java::lang::Object;
my $jci_BoundsVisitorInterface;

role org::allbinary::bounds::BoundsVisitorInterface {
}

class org::allbinary::bounds::BoundsVisitorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BoundsVisitorInterface;
        $jci_BoundsVisitorInterface = True;
    }
    
    
    
    
    
    
}


JR.register('org::allbinary::bounds::BoundsVisitorInterface', org::allbinary::bounds::BoundsVisitorInterface);
JR.register('org::allbinary::bounds::BoundsVisitorInterface_jstatics', org::allbinary::bounds::BoundsVisitorInterface_jstatics);
#jdeclare: getX_0 getY_0 maxX_0 maxY_0 minX_0 minY_0

