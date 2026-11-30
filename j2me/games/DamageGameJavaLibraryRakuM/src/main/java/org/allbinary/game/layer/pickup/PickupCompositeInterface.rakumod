# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_PickupCompositeInterface;

role org::allbinary::game::layer::pickup::PickupCompositeInterface {
}

class org::allbinary::game::layer::pickup::PickupCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PickupCompositeInterface;
        $jci_PickupCompositeInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::layer::pickup::PickupCompositeInterface', org::allbinary::game::layer::pickup::PickupCompositeInterface);
JR.register('org::allbinary::game::layer::pickup::PickupCompositeInterface_jstatics', org::allbinary::game::layer::pickup::PickupCompositeInterface_jstatics);
#jdeclare: getPickupBehavior_0 setPickupBehavior_1

