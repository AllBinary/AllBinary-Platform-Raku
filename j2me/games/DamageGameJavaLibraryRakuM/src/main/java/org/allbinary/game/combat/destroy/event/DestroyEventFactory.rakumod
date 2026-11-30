# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface;
my $jci_DestroyEventFactory;

class org::allbinary::game::combat::destroy::event::DestroyEventFactory is java::lang::Object does org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface {
    has $.jf_combatGameCanvas is rw = Any;

    submethod TWEAK() { $jci_DestroyEventFactory or org::allbinary::game::combat::destroy::event::DestroyEventFactory.jclinit; }

    method jclinit() {
        return if $jci_DestroyEventFactory;
        $jci_DestroyEventFactory = True;
    }

    method initFields_DestroyEventFactory() {
        self;
    }
    method jinit_DestroyEventFactory_1($combatGameCanvas is copy) {
        self.jinit_Object_0();
        self.initFields_DestroyEventFactory();
        $!jf_combatGameCanvas = $combatGameCanvas;
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::combat::destroy::event::DestroyedEvent').new.jinit_DestroyedEvent_1($!jf_combatGameCanvas);
    }
}


JR.register('org::allbinary::game::combat::destroy::event::DestroyEventFactory', org::allbinary::game::combat::destroy::event::DestroyEventFactory);

