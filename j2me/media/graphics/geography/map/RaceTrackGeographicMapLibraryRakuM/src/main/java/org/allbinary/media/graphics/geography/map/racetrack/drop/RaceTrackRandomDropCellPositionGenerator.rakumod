# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator;
my $jci_RaceTrackRandomDropCellPositionGenerator;
my $jsf_RaceTrackRandomDropCellPositionGenerator__SINGLETON = Any;

class org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator is org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator {
    has $.jf_myRandomFactory is rw = Any;
    has $.jf_cellsPerRowOrColumn is rw = 0;
    has $.jf_totalCells is rw = 0;
    has $.jf_rowArray is rw = Any;
    has $.jf_columnArray is rw = Any;
    has $.jf_cellWidth is rw = 0;
    has $.jf_cellHeight is rw = 0;

    submethod TWEAK() { $jci_RaceTrackRandomDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackRandomDropCellPositionGenerator;
        $jci_RaceTrackRandomDropCellPositionGenerator = True;
        org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator.jclinit;
        $jsf_RaceTrackRandomDropCellPositionGenerator__SINGLETON = JR.c('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator').new.jinit_RaceTrackRandomDropCellPositionGenerator_0();
    }
    method jsget_SINGLETON() is rw { $jci_RaceTrackRandomDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator.jclinit; $jsf_RaceTrackRandomDropCellPositionGenerator__SINGLETON }

    method initFields_RaceTrackRandomDropCellPositionGenerator() {
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        $!jf_cellsPerRowOrColumn = 3;
        $!jf_totalCells = JR.i32($!jf_cellsPerRowOrColumn * $!jf_cellsPerRowOrColumn);
        $!jf_rowArray = [0, 1, 2, 0, 1, 2, 0, 1, 2,];
        $!jf_columnArray = [0, 0, 0, 1, 1, 1, 2, 2, 2,];
        self;
    }
    method getInstance_0() {
        $jci_RaceTrackRandomDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator.jclinit;
        return $jsf_RaceTrackRandomDropCellPositionGenerator__SINGLETON;
    }
    method jinit_RaceTrackRandomDropCellPositionGenerator_0() {
        self.jinit_RaceTrackDropCellPositionGenerator_0();
        self.initFields_RaceTrackRandomDropCellPositionGenerator();
        self;
    }
    method update_2($allBinaryGameLayerManager is copy, $geographicMapInterface is copy) {
        self.org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator::update_2($allBinaryGameLayerManager, $geographicMapInterface);
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        $!jf_cellWidth = JR.idiv($tiledLayer.getCellWidth_0(), $!jf_cellsPerRowOrColumn);
        $!jf_cellHeight = JR.idiv($tiledLayer.getCellHeight_0(), $!jf_cellsPerRowOrColumn);
    }
    method drop_2($allBinaryLayerManager is copy, $index is copy) {
        my $geographicMapCellPosition = self.jf_list.get_1($index);
        my $point = $geographicMapCellPosition.getPoint_0();
        my $randomCell = $!jf_myRandomFactory.getAbsoluteNextInt_1($!jf_totalCells);
        my $row = $!jf_rowArray[$randomCell];
        my $column = $!jf_columnArray[$randomCell];
        my $x = JR.i32($point.getX_0() + (JR.i32($row * $!jf_cellWidth)));
        my $y = JR.i32($point.getY_0() + (JR.i32($column * $!jf_cellHeight)));
        my $pickedUpLayerInterfaceFactory = JR.c('org::allbinary::game::layer::drop::DropLayerFactory').getInstance_0().getRandomInstance_0();
        my $tiledLayer = self.jf_raceTrackGeographicMap.getAllBinaryTiledLayer_0();
        my $pickupLayer = JR.c('org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool').getInstance_0().getInstanceXYZ_4($pickedUpLayerInterfaceFactory, $x, $y, JR.i32($tiledLayer.getZP_0() + 3));
        $pickupLayer.setTiledLayer_1($tiledLayer);
        $allBinaryLayerManager.append_1($pickupLayer);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator', org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator);

