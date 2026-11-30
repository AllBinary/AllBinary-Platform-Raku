# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_MathVectorInterface;

role org::allbinary::logic::math::vector::MathVectorInterface {
}

class org::allbinary::logic::math::vector::MathVectorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MathVectorInterface;
        $jci_MathVectorInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::logic::math::vector::MathVectorInterface', org::allbinary::logic::math::vector::MathVectorInterface);
JR.register('org::allbinary::logic::math::vector::MathVectorInterface_jstatics', org::allbinary::logic::math::vector::MathVectorInterface_jstatics);
#jdeclare: getDirection_0 getMagnitude_0 getResult_0

