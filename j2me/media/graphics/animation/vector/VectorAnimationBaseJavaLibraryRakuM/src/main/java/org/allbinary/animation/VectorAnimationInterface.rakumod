# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimationInterface;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_VectorAnimationInterface;

role org::allbinary::animation::VectorAnimationInterface does org::allbinary::animation::IndexedAnimationInterface does org::allbinary::graphics::color::ColorCompositeInterface {
}

class org::allbinary::animation::VectorAnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VectorAnimationInterface;
        $jci_VectorAnimationInterface = True;
    }
    
}


JR.register('org::allbinary::animation::VectorAnimationInterface', org::allbinary::animation::VectorAnimationInterface);
JR.register('org::allbinary::animation::VectorAnimationInterface_jstatics', org::allbinary::animation::VectorAnimationInterface_jstatics);
#jdeclare: getPoints_1

