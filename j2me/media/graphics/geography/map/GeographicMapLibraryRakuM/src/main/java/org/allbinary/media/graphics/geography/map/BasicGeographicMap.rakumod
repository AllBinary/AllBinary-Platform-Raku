# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::SimpleGeographicMap;
need org::allbinary::media::graphics::geography::map::GeographicMapInterface;
my $jci_BasicGeographicMap;
my $jsf_BasicGeographicMap__NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = Any;

class org::allbinary::media::graphics::geography::map::BasicGeographicMap is org::allbinary::media::graphics::geography::map::SimpleGeographicMap does org::allbinary::media::graphics::geography::map::GeographicMapInterface {
    has $.jf_mathUtil is rw = Any;
    has $.jf_geographicMapCellPositionFactory is rw = Any;
    has $.jf_geographicMapCellPositionFactoryInterface is rw = Any;
    has $.jf_geographicMapCellTypeFactory is rw = Any;

    submethod TWEAK() { $jci_BasicGeographicMap or org::allbinary::media::graphics::geography::map::BasicGeographicMap.jclinit; }

    method jclinit() {
        return if $jci_BasicGeographicMap;
        $jci_BasicGeographicMap = True;
        org::allbinary::media::graphics::geography::map::SimpleGeographicMap.jclinit;
        $jsf_BasicGeographicMap__NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = JR.newArray(0, Any);
    }
    method jsget_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY() is rw { $jci_BasicGeographicMap or org::allbinary::media::graphics::geography::map::BasicGeographicMap.jclinit; $jsf_BasicGeographicMap__NULL_BASIC_GEOGRAPHIC_MAP_ARRAY }

    method initFields_BasicGeographicMap() {
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        self;
    }
    method jinit_BasicGeographicMap_9($id is copy, $name is copy, $cellTypeIdToGeographicMapCellType is copy, $tiledLayer is copy, $foregroundBasicColor is copy, $backgroundBasicColor is copy, $geographicMapCellPositionFactoryInterface is copy, $geographicMapCellPositionBaseFactory is copy, $geographicMapCellTypeFactory is copy) {
        self.jinit_SimpleGeographicMap_6($id, $name, $cellTypeIdToGeographicMapCellType, $tiledLayer, $foregroundBasicColor, $backgroundBasicColor);
        self.initFields_BasicGeographicMap();
        $!jf_geographicMapCellPositionFactoryInterface = $geographicMapCellPositionFactoryInterface;
        $!jf_geographicMapCellPositionFactory = $geographicMapCellPositionBaseFactory.getInstance_1(self);
        $!jf_geographicMapCellTypeFactory = $geographicMapCellTypeFactory;
        self;
    }
    method getCellPosition_2($direction is copy, $oldGeographicMapCellPosition is copy) {
        {
            my $jswN69613 = $direction;
            my $jsfN69613 = False;
            my $jsdN69613 = !(($jswN69613 == 0) || ($jswN69613 == 1) || ($jswN69613 == 2) || ($jswN69613 == 3));
            repeat {
            if ($jsfN69613 || ($jswN69613 == 0)) {
                $jsfN69613 = True;
                return $!jf_geographicMapCellPositionFactory.getAt_2(JR.i32($oldGeographicMapCellPosition.getColumn_0() - 1), $oldGeographicMapCellPosition.getRow_0());
            }
            if ($jsfN69613 || ($jswN69613 == 1)) {
                $jsfN69613 = True;
                return $!jf_geographicMapCellPositionFactory.getAt_2(JR.i32($oldGeographicMapCellPosition.getColumn_0() + 1), $oldGeographicMapCellPosition.getRow_0());
            }
            if ($jsfN69613 || ($jswN69613 == 2)) {
                $jsfN69613 = True;
                return $!jf_geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), JR.i32($oldGeographicMapCellPosition.getRow_0() - 1));
            }
            if ($jsfN69613 || ($jswN69613 == 3)) {
                $jsfN69613 = True;
                return $!jf_geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), JR.i32($oldGeographicMapCellPosition.getRow_0() + 1));
            }
            if ($jsfN69613 || $jsdN69613) {
                $jsfN69613 = True;
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Only Four Directions'));
            }
            } while (False);
        }
    }
    method getCellPositionNoThrow_2($direction is copy, $oldGeographicMapCellPosition is copy) {
        {
            my $jswN70084 = $direction;
            my $jsfN70084 = False;
            my $jsdN70084 = !(($jswN70084 == 0) || ($jswN70084 == 1) || ($jswN70084 == 2) || ($jswN70084 == 3));
            repeat {
            if ($jsfN70084 || ($jswN70084 == 0)) {
                $jsfN70084 = True;
                if ((JR.i32($oldGeographicMapCellPosition.getColumn_0() - 1) >= 0)) {
                    return $!jf_geographicMapCellPositionFactory.getAt_2(JR.i32($oldGeographicMapCellPosition.getColumn_0() - 1), $oldGeographicMapCellPosition.getRow_0());
                } else {
                    return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            }
            if ($jsfN70084 || ($jswN70084 == 1)) {
                $jsfN70084 = True;
                if ((JR.i32($oldGeographicMapCellPosition.getColumn_0() + 1) < self.getAllBinaryTiledLayer_0().getColumns_0())) {
                    return $!jf_geographicMapCellPositionFactory.getAt_2(JR.i32($oldGeographicMapCellPosition.getColumn_0() + 1), $oldGeographicMapCellPosition.getRow_0());
                } else {
                    return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            }
            if ($jsfN70084 || ($jswN70084 == 2)) {
                $jsfN70084 = True;
                if ((JR.i32($oldGeographicMapCellPosition.getRow_0() - 1) >= 0)) {
                    return $!jf_geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), JR.i32($oldGeographicMapCellPosition.getRow_0() - 1));
                } else {
                    return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            }
            if ($jsfN70084 || ($jswN70084 == 3)) {
                $jsfN70084 = True;
                if ((JR.i32($oldGeographicMapCellPosition.getRow_0() + 1) < self.getAllBinaryTiledLayer_0().getRows_0())) {
                    return $!jf_geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), JR.i32($oldGeographicMapCellPosition.getRow_0() + 1));
                } else {
                    return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            }
            if ($jsfN70084 || $jsdN70084) {
                $jsfN70084 = True;
                return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            }
            } while (False);
        }
    }
    method isOfFourDirections_2($oldGeographicMapCellPosition is copy, $newGeographicMapCellPosition is copy) {
        {
            my $index = 0;
            loop (; ($index < 4); JR.inc('INT', $index, 1)) {
            if ((JR.same($newGeographicMapCellPosition, self.getCellPositionNoThrow_2($index, $oldGeographicMapCellPosition)))) {
                return True;
            }
        }
        }
        return False;
    }
    method getCellPositionAtXY_2($x is copy, $y is copy) {
        my $allBinaryTiledLayer = self.getAllBinaryTiledLayer_0();
        my $i_column = $!jf_mathUtil.abs_1(JR.idiv($x, $allBinaryTiledLayer.getCellHeight_0()));
        my $i_row = $!jf_mathUtil.abs_1(JR.idiv($y, $allBinaryTiledLayer.getCellWidth_0()));
        return $!jf_geographicMapCellPositionFactory.getAt_2($i_column, $i_row);
    }
    method getCellPositionAtXYNoThrow_2($x is copy, $y is copy) {
        my $allBinaryTiledLayer = self.getAllBinaryTiledLayer_0();
        my $i_column = $!jf_mathUtil.abs_1(JR.idiv($x, $allBinaryTiledLayer.getCellHeight_0()));
        my $i_row = $!jf_mathUtil.abs_1(JR.idiv($y, $allBinaryTiledLayer.getCellWidth_0()));
        if ((($allBinaryTiledLayer.getColumns_0() > $i_column) && ($allBinaryTiledLayer.getRows_0() > $i_row))) {
            {
                return $!jf_geographicMapCellPositionFactory.getAt_2($i_column, $i_row);
                CATCH { default {
                    my $jcaughtN71743 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN71743, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN71743;
                return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        JR.throw($jcaughtN71743);
                    }
                } }
            }
        } else {
            return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    method isOnMap_1($geographicMapCellPosition is copy) {
        my $allBinaryTiledLayer = self.getAllBinaryTiledLayer_0();
        my $i_column = $geographicMapCellPosition.getColumn_0();
        my $i_row = $geographicMapCellPosition.getRow_0();
        if ((($allBinaryTiledLayer.getColumns_0() > $i_column) && ($allBinaryTiledLayer.getRows_0() > $i_row))) {
            return True;
        } else {
            return False;
        }
    }
    method getCellPositionAtNoThrow_5($x is copy, $y is copy, $x2 is copy, $y2 is copy, $geographicMapCellPositionList is copy) {
        $geographicMapCellPositionList.clear_0();
        my $allBinaryTiledLayer = self.getAllBinaryTiledLayer_0();
        my $i_columnMin = $!jf_mathUtil.abs_1(JR.idiv($x, $allBinaryTiledLayer.getCellHeight_0()));
        my $i_rowMin = $!jf_mathUtil.abs_1(JR.idiv($y, $allBinaryTiledLayer.getCellWidth_0()));
        my $i_columnMax = JR.i32($!jf_mathUtil.abs_1(JR.idiv($x2, $allBinaryTiledLayer.getCellHeight_0())) + 1);
        my $i_rowMax = JR.i32($!jf_mathUtil.abs_1(JR.idiv($y2, $allBinaryTiledLayer.getCellWidth_0())) + 1);
        {
            my $columnIndex = $i_columnMin;
            loop (; ($columnIndex < $i_columnMax); JR.inc('INT', $columnIndex, 1)) {
            {
                my $rowIndex = $i_rowMin;
                loop (; ($rowIndex < $i_rowMax); JR.inc('INT', $rowIndex, 1)) {
                if ((($allBinaryTiledLayer.getColumns_0() > $columnIndex) && ($allBinaryTiledLayer.getRows_0() > $rowIndex))) {
                    $geographicMapCellPositionList.add_1($!jf_geographicMapCellPositionFactory.getAt_2($columnIndex, $rowIndex));
                }
            }
            }
        }
        }
        return $geographicMapCellPositionList;
    }
    method getCellPositionsAt_3($layer is copy, $currentCellPositionArray is copy, $cellPositionArray is copy) {
        my $hasChanged = False;
        my $size = $cellPositionArray.elems;
        my $size2 = $cellPositionArray[0].elems;
        my $xPortion = JR.idiv($layer.getXP_0(), (JR.i32($size - 1)));
        my $yPortion = JR.idiv($layer.getYP_0(), (JR.i32($size - 1)));
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                my $x = JR.i32($xPortion * $index);
                my $y = JR.i32($yPortion * $index);
                $cellPositionArray[$index][$index2] = self.getCellPositionAtXY_2($x, $y);
                if ((!JR.same($currentCellPositionArray[$index][$index2], $cellPositionArray[$index][$index2]))) {
                    $hasChanged = True;
                }
            }
            }
        }
        }
        return $hasChanged;
    }
    method getCellTypeAtXY_2($x is copy, $y is copy) {
        my $cellPosition = self.getCellPositionAtXY_2($x, $y);
        return self.getCellTypeAt_1($cellPosition);
    }
    method getGeographicMapCellPositionFactory_0() {
        return $!jf_geographicMapCellPositionFactory;
    }
    method getGeographicMapCellPositionFactoryInterface_0() {
        return $!jf_geographicMapCellPositionFactoryInterface;
    }
    method getGeographicMapCellTypeFactory_0() {
        return $!jf_geographicMapCellTypeFactory;
    }
    method getId_0() {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getId_0();
    }
    method getName_0() {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getName_0();
    }
    method reset_0() {
        self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::reset_0();
    }
    method getAllBinaryTiledLayer_0() {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getAllBinaryTiledLayer_0();
    }
    method getCellTypeFromMapCellTypeInt_1($cellTypeId is copy) {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getCellTypeFromMapCellTypeInt_1($cellTypeId);
    }
    method getCellTypeAt_1($cellPosition is copy) {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getCellTypeAt_1($cellPosition);
    }
    method getForegroundBasicColor_0() {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getForegroundBasicColor_0();
    }
    method getBackgroundBasicColor_0() {
        return self.org::allbinary::media::graphics::geography::map::SimpleGeographicMap::getBackgroundBasicColor_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::BasicGeographicMap', org::allbinary::media::graphics::geography::map::BasicGeographicMap);

