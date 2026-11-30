# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::GeographicMapCellPositionAreaBase;
my $jci_GeographicMapCellPositionArea;

class org::allbinary::game::layer::GeographicMapCellPositionArea is org::allbinary::game::layer::GeographicMapCellPositionAreaBase {
    has $.jf_cellPositionsUtil is rw = Any;
    has $.jf_layerCoveringCellPositionsUtil is rw = Any;
    has $.jf_reusableOccupyingGeographicMapCellPositionList is rw = Any;
    has $.jf_reusableSurroundingGeographicMapCellPositionList is rw = Any;
    has $.jf_surroundingCircularIndexUtil is rw = Any;
    has $.jf_layerInterface is rw = Any;
    has $.jf_LIST is rw = Any;
    has $.jf_occupyingGeographicMapCellPositionList is rw = Any;
    has $.jf_surroundingGeographicMapCellPositionList is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPositionArea or org::allbinary::game::layer::GeographicMapCellPositionArea.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionArea;
        $jci_GeographicMapCellPositionArea = True;
        org::allbinary::game::layer::GeographicMapCellPositionAreaBase.jclinit;
    }

    method initFields_GeographicMapCellPositionArea() {
        $!jf_cellPositionsUtil = JR.c('org::allbinary::media::graphics::geography::map::CellPositionsUtil').getInstance_0();
        $!jf_layerCoveringCellPositionsUtil = JR.c('org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil').getInstance_0();
        $!jf_reusableOccupyingGeographicMapCellPositionList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(4);
        $!jf_reusableSurroundingGeographicMapCellPositionList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(12);
        $!jf_surroundingCircularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(0);
        $!jf_LIST = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_occupyingGeographicMapCellPositionList = $!jf_LIST;
        $!jf_surroundingGeographicMapCellPositionList = $!jf_LIST;
        self;
    }
    method jinit_GeographicMapCellPositionArea_1($layerInterface is copy) {
        self.jinit_GeographicMapCellPositionAreaBase_0();
        self.initFields_GeographicMapCellPositionArea();
        $!jf_layerInterface = $layerInterface;
        self;
    }
    method update_1($geographicMapInterface is copy) {
        $!jf_occupyingGeographicMapCellPositionList = $!jf_layerCoveringCellPositionsUtil.getAllXY_5($geographicMapInterface, $!jf_layerInterface, $!jf_layerInterface.getXP_0(), $!jf_layerInterface.getYP_0(), $!jf_reusableOccupyingGeographicMapCellPositionList);
        $!jf_surroundingGeographicMapCellPositionList = $!jf_cellPositionsUtil.getAllSurrounding_3($geographicMapInterface, $!jf_occupyingGeographicMapCellPositionList, $!jf_reusableSurroundingGeographicMapCellPositionList);
        $!jf_surroundingCircularIndexUtil.setSize_1($!jf_surroundingGeographicMapCellPositionList.size_0());
    }
    method getOccupyingGeographicMapCellPositionList_0() {
        return $!jf_occupyingGeographicMapCellPositionList;
    }
    method getSurroundingGeographicMapCellPositionList_0() {
        return $!jf_surroundingGeographicMapCellPositionList;
    }
    method getNextSurroundingGeographicMapCellPosition_0() {
        my $geographicMapCellPosition = $!jf_surroundingGeographicMapCellPositionList.get_1($!jf_surroundingCircularIndexUtil.getIndex_0());
        $!jf_surroundingCircularIndexUtil.next_0();
        return $geographicMapCellPosition;
    }
}


JR.register('org::allbinary::game::layer::GeographicMapCellPositionArea', org::allbinary::game::layer::GeographicMapCellPositionArea);

