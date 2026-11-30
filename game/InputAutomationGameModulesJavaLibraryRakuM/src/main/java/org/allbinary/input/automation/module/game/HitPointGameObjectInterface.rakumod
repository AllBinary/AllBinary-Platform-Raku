# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::game::MeteredGameObjectInterface;
my $jci_HitPointGameObjectInterface;

role org::allbinary::input::automation::module::game::HitPointGameObjectInterface does org::allbinary::input::automation::module::game::MeteredGameObjectInterface {
}

class org::allbinary::input::automation::module::game::HitPointGameObjectInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HitPointGameObjectInterface;
        $jci_HitPointGameObjectInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::input::automation::module::game::HitPointGameObjectInterface', org::allbinary::input::automation::module::game::HitPointGameObjectInterface);
JR.register('org::allbinary::input::automation::module::game::HitPointGameObjectInterface_jstatics', org::allbinary::input::automation::module::game::HitPointGameObjectInterface_jstatics);
#jdeclare: isMoreThan_1 isCloseDeath_0 isDamaged_0

