# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
my $jci_DamageableInterface;

role org::allbinary::game::combat::damage::DamageableInterface does org::allbinary::layer::NamedInterface {
}

class org::allbinary::game::combat::damage::DamageableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DamageableInterface;
        $jci_DamageableInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::combat::damage::DamageableInterface', org::allbinary::game::combat::damage::DamageableInterface);
JR.register('org::allbinary::game::combat::damage::DamageableInterface_jstatics', org::allbinary::game::combat::damage::DamageableInterface_jstatics);
#jdeclare: damage_2 getDamage_1

