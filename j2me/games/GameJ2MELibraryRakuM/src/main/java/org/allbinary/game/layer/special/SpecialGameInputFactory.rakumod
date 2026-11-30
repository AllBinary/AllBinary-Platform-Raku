# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpecialGameInputFactory;
my $jsf_SpecialGameInputFactory__NO_SPECIAL_GAME_INPUT = Any;

class org::allbinary::game::layer::special::SpecialGameInputFactory is java::lang::Object {

    submethod TWEAK() { $jci_SpecialGameInputFactory or org::allbinary::game::layer::special::SpecialGameInputFactory.jclinit; }

    method jclinit() {
        return if $jci_SpecialGameInputFactory;
        $jci_SpecialGameInputFactory = True;
        $jsf_SpecialGameInputFactory__NO_SPECIAL_GAME_INPUT = JR.c('org::allbinary::game::layer::special::SpecialGameInput').new.jinit_SpecialGameInput_0();
    }
    method jsget_NO_SPECIAL_GAME_INPUT() is rw { $jci_SpecialGameInputFactory or org::allbinary::game::layer::special::SpecialGameInputFactory.jclinit; $jsf_SpecialGameInputFactory__NO_SPECIAL_GAME_INPUT }

    method initFields_SpecialGameInputFactory() {
        self;
    }

    method jinit_SpecialGameInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_SpecialGameInputFactory();
        self;
    }
}


JR.register('org::allbinary::game::layer::special::SpecialGameInputFactory', org::allbinary::game::layer::special::SpecialGameInputFactory);

