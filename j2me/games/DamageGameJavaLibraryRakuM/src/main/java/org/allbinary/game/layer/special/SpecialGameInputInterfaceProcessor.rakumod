# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputProcessor;
my $jci_SpecialGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor is org::allbinary::game::input::GameInputProcessor {
    has $.jf_specialGameInputInterface is rw = Any;

    submethod TWEAK() { $jci_SpecialGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialGameInputInterfaceProcessor;
        $jci_SpecialGameInputInterfaceProcessor = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_SpecialGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_GameInputProcessor_0();
        self.initFields_SpecialGameInputInterfaceProcessor();
        $!jf_specialGameInputInterface = $collidableDestroyableDamageableLayer;
        self;
    }
}


JR.register('org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor);

