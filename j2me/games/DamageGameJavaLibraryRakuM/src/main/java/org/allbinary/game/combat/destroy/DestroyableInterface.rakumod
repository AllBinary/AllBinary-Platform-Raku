# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
my $jci_DestroyableInterface;

role org::allbinary::game::combat::destroy::DestroyableInterface does org::allbinary::layer::NamedInterface {
}

class org::allbinary::game::combat::destroy::DestroyableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DestroyableInterface;
        $jci_DestroyableInterface = True;
    }
    
}


JR.register('org::allbinary::game::combat::destroy::DestroyableInterface', org::allbinary::game::combat::destroy::DestroyableInterface);
JR.register('org::allbinary::game::combat::destroy::DestroyableInterface_jstatics', org::allbinary::game::combat::destroy::DestroyableInterface_jstatics);
#jdeclare: isDestroyed_0

