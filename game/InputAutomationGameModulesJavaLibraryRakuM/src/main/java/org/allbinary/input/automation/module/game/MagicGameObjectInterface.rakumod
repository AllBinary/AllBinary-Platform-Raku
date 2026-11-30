# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::game::MeteredGameObjectInterface;
my $jci_MagicGameObjectInterface;

role org::allbinary::input::automation::module::game::MagicGameObjectInterface does org::allbinary::input::automation::module::game::MeteredGameObjectInterface {
}

class org::allbinary::input::automation::module::game::MagicGameObjectInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MagicGameObjectInterface;
        $jci_MagicGameObjectInterface = True;
    }
}


JR.register('org::allbinary::input::automation::module::game::MagicGameObjectInterface', org::allbinary::input::automation::module::game::MagicGameObjectInterface);
JR.register('org::allbinary::input::automation::module::game::MagicGameObjectInterface_jstatics', org::allbinary::input::automation::module::game::MagicGameObjectInterface_jstatics);

