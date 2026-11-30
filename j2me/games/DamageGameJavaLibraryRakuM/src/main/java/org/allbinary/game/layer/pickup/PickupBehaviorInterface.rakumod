# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_PickupBehaviorInterface;

role org::allbinary::game::layer::pickup::PickupBehaviorInterface {
}

class org::allbinary::game::layer::pickup::PickupBehaviorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PickupBehaviorInterface;
        $jci_PickupBehaviorInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::layer::pickup::PickupBehaviorInterface', org::allbinary::game::layer::pickup::PickupBehaviorInterface);
JR.register('org::allbinary::game::layer::pickup::PickupBehaviorInterface_jstatics', org::allbinary::game::layer::pickup::PickupBehaviorInterface_jstatics);
#jdeclare: doPickup_1 doPickupLayer_1

