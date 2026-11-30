# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_TerrainEvent;

class org::allbinary::game::terrain::TerrainEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_basicTerrainInfo is rw = Any;

    submethod TWEAK() { $jci_TerrainEvent or org::allbinary::game::terrain::TerrainEvent.jclinit; }

    method jclinit() {
        return if $jci_TerrainEvent;
        $jci_TerrainEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_TerrainEvent() {
        $!jf_basicTerrainInfo = JR.c('org::allbinary::game::terrain::BasicTerrainInfo').jsget_NULL_BASIC_TERRAIN_INFO;
        self;
    }
    method jinit_TerrainEvent_1($basicTerrainInfo is copy) {
        self.jinit_AllBinaryEventObject_1($basicTerrainInfo);
        self.initFields_TerrainEvent();
        self.setBasicTerrainInfo_1($!jf_basicTerrainInfo);
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("TerrainEvent: \n");
        $stringBuffer.append_1('LayerInterface: ');
        $stringBuffer.append_1($!jf_basicTerrainInfo.toString_0());
        return $stringBuffer.toString_0();
    }
    method getBasicTerrainInfo_0() {
        return $!jf_basicTerrainInfo;
    }
    method setBasicTerrainInfo_1($basicTerrainInfo is copy) {
        $!jf_basicTerrainInfo = $basicTerrainInfo;
    }
    method setBasicTerrainInfoForCircularStaticPool_1($basicTerrainInfo is copy) {
        $!jf_basicTerrainInfo = $basicTerrainInfo;
    }
}


JR.register('org::allbinary::game::terrain::TerrainEvent', org::allbinary::game::terrain::TerrainEvent);

