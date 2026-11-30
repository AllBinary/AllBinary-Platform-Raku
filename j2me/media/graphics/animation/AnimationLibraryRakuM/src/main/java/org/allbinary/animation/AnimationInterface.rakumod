# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::LocationPaintableInterface;
my $jci_AnimationInterface;

role org::allbinary::animation::AnimationInterface does org::allbinary::graphics::paint::LocationPaintableInterface {
}

class org::allbinary::animation::AnimationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AnimationInterface;
        $jci_AnimationInterface = True;
    }
    
    
}


JR.register('org::allbinary::animation::AnimationInterface', org::allbinary::animation::AnimationInterface);
JR.register('org::allbinary::animation::AnimationInterface_jstatics', org::allbinary::animation::AnimationInterface_jstatics);
#jdeclare: nextFrame_0 paintThreedXYZ_4

