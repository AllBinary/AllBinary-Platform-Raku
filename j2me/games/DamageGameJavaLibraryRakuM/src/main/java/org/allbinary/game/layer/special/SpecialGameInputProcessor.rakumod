# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputProcessor;
my $jci_SpecialGameInputProcessor;

class org::allbinary::game::layer::special::SpecialGameInputProcessor is org::allbinary::game::input::GameInputProcessor {
    has $.jf_collidableDestroyableDamageableLayer is rw = Any;

    submethod TWEAK() { $jci_SpecialGameInputProcessor or org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialGameInputProcessor;
        $jci_SpecialGameInputProcessor = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_SpecialGameInputProcessor() {
        self;
    }
    method jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_GameInputProcessor_0();
        self.initFields_SpecialGameInputProcessor();
        $!jf_collidableDestroyableDamageableLayer = $collidableDestroyableDamageableLayer;
        self;
    }
}


JR.register('org::allbinary::game::layer::special::SpecialGameInputProcessor', org::allbinary::game::layer::special::SpecialGameInputProcessor);

