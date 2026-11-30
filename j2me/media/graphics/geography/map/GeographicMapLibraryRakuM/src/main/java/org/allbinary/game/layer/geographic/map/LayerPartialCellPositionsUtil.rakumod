# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerPartialCellPositionsUtil;
my $jsf_LayerPartialCellPositionsUtil__instance = Any;

class org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil is java::lang::Object {

    submethod TWEAK() { $jci_LayerPartialCellPositionsUtil or org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil.jclinit; }

    method jclinit() {
        return if $jci_LayerPartialCellPositionsUtil;
        $jci_LayerPartialCellPositionsUtil = True;
        $jsf_LayerPartialCellPositionsUtil__instance = JR.c('org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil').new.jinit_LayerPartialCellPositionsUtil_0();
    }
    method jsget_instance() is rw { $jci_LayerPartialCellPositionsUtil or org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil.jclinit; $jsf_LayerPartialCellPositionsUtil__instance }

    method initFields_LayerPartialCellPositionsUtil() {
        self;
    }

    method jinit_LayerPartialCellPositionsUtil_0() {
        self.jinit_Object_0();
        self.initFields_LayerPartialCellPositionsUtil();
        self;
    }
    method getAll_3($geographicMapInterface is copy, $layerInterface is copy, $reusableList is copy) {
        $reusableList.clear_0();
        my $topLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2($layerInterface.getXP_0(), $layerInterface.getYP_0());
        my $topRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()), $layerInterface.getYP_0());
        my $bottomLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2($layerInterface.getXP_0(), JR.i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()));
        my $bottomRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()), JR.i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()));
        if ((!JR.same($topLeftGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $reusableList.add_1($topLeftGeographicMapCellPosition);
        }
        if (((!JR.same($topRightGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!JR.same($topLeftGeographicMapCellPosition, $topRightGeographicMapCellPosition)))) {
            $reusableList.add_1($topRightGeographicMapCellPosition);
        }
        if (((!JR.same($bottomLeftGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList.contains_1($bottomLeftGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomLeftGeographicMapCellPosition);
        }
        if (((!JR.same($bottomRightGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList.contains_1($bottomRightGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomRightGeographicMapCellPosition);
        }
        return $reusableList;
    }
    method getAllDXY_5($geographicMapInterface is copy, $layerInterface is copy, $dx is copy, $dy is copy, $reusableList is copy) {
        $reusableList.clear_0();
        my $topLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32($layerInterface.getXP_0() + $dx), JR.i32($layerInterface.getYP_0() + $dy));
        my $topRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(JR.i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()) + $dx), JR.i32($layerInterface.getYP_0() + $dy));
        my $bottomLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32($layerInterface.getXP_0() + $dx), JR.i32(JR.i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()) + $dy));
        my $bottomRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(JR.i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()) + $dx), JR.i32(JR.i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()) + $dy));
        if ((!JR.same($topLeftGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $reusableList.add_1($topLeftGeographicMapCellPosition);
        }
        if (((!JR.same($topRightGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!JR.same($topLeftGeographicMapCellPosition, $topRightGeographicMapCellPosition)))) {
            $reusableList.add_1($topRightGeographicMapCellPosition);
        }
        if (((!JR.same($bottomLeftGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList.contains_1($bottomLeftGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomLeftGeographicMapCellPosition);
        }
        if (((!JR.same($bottomRightGeographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!$reusableList.contains_1($bottomRightGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomRightGeographicMapCellPosition);
        }
        return $reusableList;
    }
    method getInstance_0() {
        $jci_LayerPartialCellPositionsUtil or org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil.jclinit;
        return $jsf_LayerPartialCellPositionsUtil__instance;
    }
}


JR.register('org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil', org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil);

