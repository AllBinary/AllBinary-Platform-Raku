# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface;
my $jci_TerrainEventFactory;

class org::allbinary::game::terrain::TerrainEventFactory is java::lang::Object does org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface {

    submethod TWEAK() { $jci_TerrainEventFactory or org::allbinary::game::terrain::TerrainEventFactory.jclinit; }

    method jclinit() {
        return if $jci_TerrainEventFactory;
        $jci_TerrainEventFactory = True;
    }

    method initFields_TerrainEventFactory() {
        self;
    }
    method jinit_TerrainEventFactory_0() {
        self.jinit_Object_0();
        self.initFields_TerrainEventFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::terrain::TerrainEvent').new.jinit_TerrainEvent_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
}


JR.register('org::allbinary::game::terrain::TerrainEventFactory', org::allbinary::game::terrain::TerrainEventFactory);

