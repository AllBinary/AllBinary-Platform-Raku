# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerCoveringCellPositionsUtil;
my $jsf_LayerCoveringCellPositionsUtil__instance = Any;

class org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil is java::lang::Object {
    has $.jf_cellPositionsUtil is rw = Any;

    submethod TWEAK() { $jci_LayerCoveringCellPositionsUtil or org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil.jclinit; }

    method jclinit() {
        return if $jci_LayerCoveringCellPositionsUtil;
        $jci_LayerCoveringCellPositionsUtil = True;
        $jsf_LayerCoveringCellPositionsUtil__instance = JR.c('org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil').new.jinit_LayerCoveringCellPositionsUtil_0();
    }
    method jsget_instance() is rw { $jci_LayerCoveringCellPositionsUtil or org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil.jclinit; $jsf_LayerCoveringCellPositionsUtil__instance }

    method initFields_LayerCoveringCellPositionsUtil() {
        $!jf_cellPositionsUtil = JR.c('org::allbinary::media::graphics::geography::map::CellPositionsUtil').getInstance_0();
        self;
    }

    method jinit_LayerCoveringCellPositionsUtil_0() {
        self.jinit_Object_0();
        self.initFields_LayerCoveringCellPositionsUtil();
        self;
    }
    method getInstance_0() {
        $jci_LayerCoveringCellPositionsUtil or org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil.jclinit;
        return $jsf_LayerCoveringCellPositionsUtil__instance;
    }
    method getAllXY_5($geographicMapInterface is copy, $layerInterface is copy, $x is copy, $y is copy, $reusableList is copy) {
        my $topLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($x, $y);
        return self.getAll_4($geographicMapInterface, $topLeftGeographicMapCellPosition, $layerInterface, $reusableList);
    }
    method getAll_4($geographicMapInterface is copy, $topLeftGeographicMapCellPosition is copy, $layerInterface is copy, $reusableList is copy) {
        $reusableList.clear_0();
        my $columns = JR.idiv($layerInterface.getWidth_0(), $geographicMapInterface.getAllBinaryTiledLayer_0().getCellWidth_0());
        my $rows = JR.idiv($layerInterface.getHeight_0(), $geographicMapInterface.getAllBinaryTiledLayer_0().getCellHeight_0());
        if (($columns == 0)) {
            $columns = 1;
        }
        if (($rows == 0)) {
            $rows = 1;
        }
        return $!jf_cellPositionsUtil.getAll_5($geographicMapInterface, $topLeftGeographicMapCellPosition, $columns, $rows, $reusableList);
    }
}


JR.register('org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil', org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil);

