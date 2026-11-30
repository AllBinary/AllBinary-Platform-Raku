# Generated Code Do Not Modify
# package org.allbinary.game.part
use v6.d;
need JR;
need java::lang::Object;
my $jci_PartFactoryInterface;

role org::allbinary::game::part::PartFactoryInterface {
}

class org::allbinary::game::part::PartFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PartFactoryInterface;
        $jci_PartFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::game::part::PartFactoryInterface', org::allbinary::game::part::PartFactoryInterface);
JR.register('org::allbinary::game::part::PartFactoryInterface_jstatics', org::allbinary::game::part::PartFactoryInterface_jstatics);
#jdeclare: getInstance_2

