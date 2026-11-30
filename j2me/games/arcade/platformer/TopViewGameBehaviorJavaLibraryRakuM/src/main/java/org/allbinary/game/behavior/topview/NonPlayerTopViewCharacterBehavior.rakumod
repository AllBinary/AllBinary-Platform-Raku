# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::behavior::topview::TopViewCharacterBehavior;
my $jci_NonPlayerTopViewCharacterBehavior;

class org::allbinary::game::behavior::topview::NonPlayerTopViewCharacterBehavior is org::allbinary::game::behavior::topview::TopViewCharacterBehavior {
    has $.jf_geographicMapBehavior is rw = Any;
    has $.jf_CLIFF is rw = Any;

    submethod TWEAK() { $jci_NonPlayerTopViewCharacterBehavior or org::allbinary::game::behavior::topview::NonPlayerTopViewCharacterBehavior.jclinit; }

    method jclinit() {
        return if $jci_NonPlayerTopViewCharacterBehavior;
        $jci_NonPlayerTopViewCharacterBehavior = True;
        org::allbinary::game::behavior::topview::TopViewCharacterBehavior.jclinit;
    }

    method initFields_NonPlayerTopViewCharacterBehavior() {
        $!jf_geographicMapBehavior = JR.c('org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior').new.jinit_MultiGeographicMapBehavior_0();
        $!jf_CLIFF = JR.c('org::allbinary::game::terrain::BasicTerrainInfo').new.jinit_BasicTerrainInfo_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_DOWN);
        self;
    }

    method jinit_NonPlayerTopViewCharacterBehavior_0() {
        self.jinit_TopViewCharacterBehavior_0();
        self.initFields_NonPlayerTopViewCharacterBehavior();
        self;
    }
    method terrainEvent_7($layer is copy, $direction is copy, $x is copy, $y is copy, $geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy) {
        my $maxColumns = $geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0().getColumns_0();
        if ((($geographicMapCellPosition.getColumn_0() > 0) && ($geographicMapCellPosition.getColumn_0() < $maxColumns))) {
            my $nextTerrainGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            my $geographicMapCellPositionFactory = $geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0();
            if ((JR.same($direction, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_LEFT))) {
                $nextTerrainGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2(JR.i32($geographicMapCellPosition.getColumn_0() - 1), $geographicMapCellPosition.getRow_0());
            } elsif ((JR.same($direction, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_RIGHT))) {
                $nextTerrainGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2(JR.i32($geographicMapCellPosition.getColumn_0() + 1), $geographicMapCellPosition.getRow_0());
            }
            $!jf_geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $nextTerrainGeographicMapCellPosition);
            my $hasSolidBlock = self.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ((!$hasSolidBlock)) {
                my $terrainEvent = JR.c('org::allbinary::game::terrain::TerrainEventCircularStaticPool').getInstance_0().getNext_1($!jf_CLIFF);
                JR.c('org::allbinary::game::terrain::TerrainEventHandler').getInstance_1($layer).fireEvent_1($terrainEvent);
            }
        }
    }
    method terrainMove_4($layer is copy, $geographicMapInterfaceArray is copy, $x is copy, $y is copy) {
        $layer.moveDXY_2($x, $y);
    }
}


JR.register('org::allbinary::game::behavior::topview::NonPlayerTopViewCharacterBehavior', org::allbinary::game::behavior::topview::NonPlayerTopViewCharacterBehavior);

