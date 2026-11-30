# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_CellPositionsUtil;
my $jsf_CellPositionsUtil__instance = Any;

class org::allbinary::media::graphics::geography::map::CellPositionsUtil is java::lang::Object {
    has $.jf_reusableSingleThreadedSurroundingList is rw = Any;
    has $.jf_surroundArray is rw = Any;

    submethod TWEAK() { $jci_CellPositionsUtil or org::allbinary::media::graphics::geography::map::CellPositionsUtil.jclinit; }

    method jclinit() {
        return if $jci_CellPositionsUtil;
        $jci_CellPositionsUtil = True;
        $jsf_CellPositionsUtil__instance = JR.c('org::allbinary::media::graphics::geography::map::CellPositionsUtil').new.jinit_CellPositionsUtil_0();
    }
    method jsget_instance() is rw { $jci_CellPositionsUtil or org::allbinary::media::graphics::geography::map::CellPositionsUtil.jclinit; $jsf_CellPositionsUtil__instance }

    method initFields_CellPositionsUtil() {
        $!jf_reusableSingleThreadedSurroundingList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(8);
        $!jf_surroundArray = [[JR.i32(-1), JR.i32(-1),], [0, JR.i32(-1),], [1, JR.i32(-1),], [JR.i32(-1), 1,], [0, 1,], [1, 1,], [1, 0,], [JR.i32(-1), 0,],];
        self;
    }

    method jinit_CellPositionsUtil_0() {
        self.jinit_Object_0();
        self.initFields_CellPositionsUtil();
        self;
    }
    method getInstance_0() {
        $jci_CellPositionsUtil or org::allbinary::media::graphics::geography::map::CellPositionsUtil.jclinit;
        return $jsf_CellPositionsUtil__instance;
    }
    method getAll_5($geographicMapInterface is copy, $topRightGeographicMapCellPosition is copy, $columns is copy, $rows is copy, $reusableList is copy) {
        $reusableList.clear_0();
        my $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $lastColumn = JR.i32($topRightGeographicMapCellPosition.getColumn_0() + $columns);
        my $lastRow = JR.i32($topRightGeographicMapCellPosition.getRow_0() + $rows);
        if ((((($columns > 1) && ($lastColumn > $geographicMapInterface.getAllBinaryTiledLayer_0().getColumns_0()))) || ((($rows > 1) && ($lastRow > $geographicMapInterface.getAllBinaryTiledLayer_0().getRows_0()))))) {
            return $reusableList;
        }
        {
            my $rowIndex = 0;
            loop (; ($rowIndex < $rows); JR.inc('INT', $rowIndex, 1)) {
            {
                my $columnIndex = 0;
                loop (; ($columnIndex < $columns); JR.inc('INT', $columnIndex, 1)) {
                my $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2(JR.i32($topRightGeographicMapCellPosition.getColumn_0() + $columnIndex), JR.i32($topRightGeographicMapCellPosition.getRow_0() + $rowIndex));
                $reusableList.add_1($geographicMapCellPosition);
            }
            }
        }
        }
        return $reusableList;
    }
    method getAllSurrounding_3($geographicMapInterface is copy, $occupyList is copy, $reusableList is copy) {
        $reusableList.clear_0();
        {
            my $index = JR.i32($occupyList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $layerGeographicMapCellPosition = $occupyList.get_1($index);
            my $surroundingGeographicMapCellPositionList = self.getAllSurroundingAt_3($geographicMapInterface, $layerGeographicMapCellPosition, $!jf_reusableSingleThreadedSurroundingList);
            {
                my $index2 = JR.i32($surroundingGeographicMapCellPositionList.size_0() - 1);
                loop (; ($index2 >= 0); JR.inc('INT', $index2, -1)) {
                my $geographicMapCellPosition = $surroundingGeographicMapCellPositionList.get_1($index2);
                if (((!$reusableList.contains_1($geographicMapCellPosition)) && (!$occupyList.contains_1($geographicMapCellPosition)))) {
                    $reusableList.add_1($geographicMapCellPosition);
                }
            }
            }
        }
        }
        return $reusableList;
    }
    method getAllSurroundingAt_3($geographicMapInterface is copy, $layerGeographicMapCellPosition is copy, $reusableSurroundingList is copy) {
        $reusableSurroundingList.clear_0();
        my $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $row = 0;
        my $column = 0;
        {
            my $index = 0;
            loop (; ($index < 8); JR.inc('INT', $index, 1)) {
            $column = JR.arith('PLUS', $layerGeographicMapCellPosition.getColumn_0(), $!jf_surroundArray[$index][0]);
            $row = JR.arith('PLUS', $layerGeographicMapCellPosition.getRow_0(), $!jf_surroundArray[$index][1]);
            if ($tiledLayer.isOnTileLayer_2($column, $row)) {
                my $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($column, $row);
                $reusableSurroundingList.add_1($geographicMapCellPosition);
            }
        }
        }
        return $reusableSurroundingList;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::CellPositionsUtil', org::allbinary::media::graphics::geography::map::CellPositionsUtil);

