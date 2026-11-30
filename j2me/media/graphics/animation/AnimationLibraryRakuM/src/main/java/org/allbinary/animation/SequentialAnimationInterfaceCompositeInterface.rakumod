# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimationInterfaceCompositeInterface;
my $jci_SequentialAnimationInterfaceCompositeInterface;

role org::allbinary::animation::SequentialAnimationInterfaceCompositeInterface does org::allbinary::animation::IndexedAnimationInterfaceCompositeInterface {
}

class org::allbinary::animation::SequentialAnimationInterfaceCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SequentialAnimationInterfaceCompositeInterface;
        $jci_SequentialAnimationInterfaceCompositeInterface = True;
    }
}


JR.register('org::allbinary::animation::SequentialAnimationInterfaceCompositeInterface', org::allbinary::animation::SequentialAnimationInterfaceCompositeInterface);
JR.register('org::allbinary::animation::SequentialAnimationInterfaceCompositeInterface_jstatics', org::allbinary::animation::SequentialAnimationInterfaceCompositeInterface_jstatics);

