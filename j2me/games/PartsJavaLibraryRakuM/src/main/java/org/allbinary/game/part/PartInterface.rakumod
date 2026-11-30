# Generated Code Do Not Modify
# package org.allbinary.game.part
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::PaintableInterface;
need org::allbinary::animation::AnimationInterfaceCompositeInterface;
my $jci_PartInterface;

role org::allbinary::game::part::PartInterface does org::allbinary::graphics::paint::PaintableInterface does org::allbinary::animation::AnimationInterfaceCompositeInterface {
}

class org::allbinary::game::part::PartInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PartInterface;
        $jci_PartInterface = True;
    }
}


JR.register('org::allbinary::game::part::PartInterface', org::allbinary::game::part::PartInterface);
JR.register('org::allbinary::game::part::PartInterface_jstatics', org::allbinary::game::part::PartInterface_jstatics);

