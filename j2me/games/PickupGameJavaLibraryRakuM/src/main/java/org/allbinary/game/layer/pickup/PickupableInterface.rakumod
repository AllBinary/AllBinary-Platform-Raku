# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_PickupableInterface;

role org::allbinary::game::layer::pickup::PickupableInterface {
}

class org::allbinary::game::layer::pickup::PickupableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PickupableInterface;
        $jci_PickupableInterface = True;
    }
}


JR.register('org::allbinary::game::layer::pickup::PickupableInterface', org::allbinary::game::layer::pickup::PickupableInterface);
JR.register('org::allbinary::game::layer::pickup::PickupableInterface_jstatics', org::allbinary::game::layer::pickup::PickupableInterface_jstatics);

