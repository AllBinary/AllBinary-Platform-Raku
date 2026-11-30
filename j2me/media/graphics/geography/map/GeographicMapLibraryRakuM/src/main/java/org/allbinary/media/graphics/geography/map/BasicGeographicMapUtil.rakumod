# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGeographicMapUtil;
my $jsf_BasicGeographicMapUtil__instance = Any;

class org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicGeographicMapUtil or org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicGeographicMapUtil;
        $jci_BasicGeographicMapUtil = True;
        $jsf_BasicGeographicMapUtil__instance = JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil').new.jinit_BasicGeographicMapUtil_0();
    }
    method jsget_instance() is rw { $jci_BasicGeographicMapUtil or org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil.jclinit; $jsf_BasicGeographicMapUtil__instance }

    method initFields_BasicGeographicMapUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_BasicGeographicMapUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicGeographicMapUtil();
        self;
    }
    method getInstance_0() {
        $jci_BasicGeographicMapUtil or org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil.jclinit;
        return $jsf_BasicGeographicMapUtil__instance;
    }
    method getBorderingRow_2($direction is copy, $oldGeographicMapCellPosition is copy) {
        my $LOCATION_CHANGE = 1;
        {
            my $jswN69721 = $direction;
            my $jsfN69721 = False;
            my $jsdN69721 = !(($jswN69721 == 0) || ($jswN69721 == 1) || ($jswN69721 == 2) || ($jswN69721 == 3));
            repeat {
            if ($jsfN69721 || ($jswN69721 == 0)) {
                $jsfN69721 = True;
                return $oldGeographicMapCellPosition.getRow_0();
            }
            if ($jsfN69721 || ($jswN69721 == 1)) {
                $jsfN69721 = True;
                return $oldGeographicMapCellPosition.getRow_0();
            }
            if ($jsfN69721 || ($jswN69721 == 2)) {
                $jsfN69721 = True;
                return JR.i32($oldGeographicMapCellPosition.getRow_0() + $LOCATION_CHANGE);
            }
            if ($jsfN69721 || ($jswN69721 == 3)) {
                $jsfN69721 = True;
                return JR.i32($oldGeographicMapCellPosition.getRow_0() - $LOCATION_CHANGE);
            }
            if ($jsfN69721 || $jsdN69721) {
                $jsfN69721 = True;
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Only Four Directions'));
            }
            } while (False);
        }
    }
    method getBorderingColumn_2($direction is copy, $oldGeographicMapCellPosition is copy) {
        my $LOCATION_CHANGE = 1;
        {
            my $jswN70056 = $direction;
            my $jsfN70056 = False;
            my $jsdN70056 = !(($jswN70056 == 0) || ($jswN70056 == 1) || ($jswN70056 == 2) || ($jswN70056 == 3));
            repeat {
            if ($jsfN70056 || ($jswN70056 == 0)) {
                $jsfN70056 = True;
                return JR.i32($oldGeographicMapCellPosition.getColumn_0() - $LOCATION_CHANGE);
            }
            if ($jsfN70056 || ($jswN70056 == 1)) {
                $jsfN70056 = True;
                return JR.i32($oldGeographicMapCellPosition.getColumn_0() + $LOCATION_CHANGE);
            }
            if ($jsfN70056 || ($jswN70056 == 2)) {
                $jsfN70056 = True;
                return $oldGeographicMapCellPosition.getColumn_0();
            }
            if ($jsfN70056 || ($jswN70056 == 3)) {
                $jsfN70056 = True;
                return $oldGeographicMapCellPosition.getColumn_0();
            }
            if ($jsfN70056 || $jsdN70056) {
                $jsfN70056 = True;
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Only Four Directions'));
            }
            } while (False);
        }
    }
    method isSameCellPosition_2($fromGeographicMapCellPosition is copy, $toGeographicMapCellPosition is copy) {
        my $fromColumn = $fromGeographicMapCellPosition.getColumn_0();
        my $fromRow = $fromGeographicMapCellPosition.getRow_0();
        my $goColumn = $toGeographicMapCellPosition.getColumn_0();
        my $goRow = $toGeographicMapCellPosition.getRow_0();
        if ((($fromColumn == $goColumn) && ($fromRow == $goRow))) {
            return True;
        } else {
            return False;
        }
    }
    method createAllBinaryTiledLayerArray_1($geographicMapInterfaceArray is copy) {
        my $tiledLayerArray = JR.newArray($geographicMapInterfaceArray.elems, Any);
        return self.getAllBinaryTiledLayerArray_3($geographicMapInterfaceArray, $tiledLayerArray, 0);
    }
    method getAllBinaryTiledLayerArray_3($geographicMapInterfaceArray is copy, $tiledLayerArray is copy, $startIndex is copy) {
        my $geographicMapInterface = Any;
        my $size = $geographicMapInterfaceArray.elems;
        my $count = 0;
        {
            my $index = JR.i32($size + $startIndex);
            loop (; (JR.inc('INT', $index, -1) >= $startIndex); ) {
            $geographicMapInterface = $geographicMapInterfaceArray[$index];
            $tiledLayerArray[JR.postInc('INT', $count, 1)] = $geographicMapInterface.getAllBinaryTiledLayer_0();
        }
        }
        return $tiledLayerArray;
    }
    method move_3($geographicMapInterfaceArray is copy, $dx is copy, $dy is copy) {
        my $geographicMapInterface = Any;
        my $size = $geographicMapInterfaceArray.elems;
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $geographicMapInterface = $geographicMapInterfaceArray[$index];
            $geographicMapInterface.getAllBinaryTiledLayer_0().moveDXY_2($dx, $dy);
        }
        }
    }
    method setPosition_3($geographicMapInterfaceArray is copy, $x is copy, $y is copy) {
        my $geographicMapInterface = Any;
        my $size = $geographicMapInterfaceArray.elems;
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $geographicMapInterface = $geographicMapInterfaceArray[$index];
            $geographicMapInterface.getAllBinaryTiledLayer_0().setPosition_3($x, $y, $geographicMapInterface.getAllBinaryTiledLayer_0().getZP_0());
        }
        }
    }
}


JR.register('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil', org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil);

