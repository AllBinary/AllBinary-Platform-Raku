# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase;
my $jci_CustomMapGenerator;

class org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator is org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase {
    has $.jf_customMapArray is rw = Any;
    has $.jf_raceTrackGeographicMap is rw = Any;
    has $.jf_geographicMapCellTypeFactory is rw = Any;
    has $.jf_dropCellPositionHistory is rw = Any;

    submethod TWEAK() { $jci_CustomMapGenerator or org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator.jclinit; }

    method jclinit() {
        return if $jci_CustomMapGenerator;
        $jci_CustomMapGenerator = True;
        org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase.jclinit;
    }

    method initFields_CustomMapGenerator() {
        $!jf_dropCellPositionHistory = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0();
        self;
    }
    method jinit_CustomMapGenerator_1($raceTrackGeographicMap is copy) {
        self.jinit_CustomMapGeneratorBase_0();
        self.initFields_CustomMapGenerator();
        $!jf_raceTrackGeographicMap = $raceTrackGeographicMap;
        $!jf_geographicMapCellTypeFactory = $!jf_raceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        my $mapArray = $raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0();
        my $size2 = $mapArray[0].elems;
        $!jf_customMapArray = JR.newArray2($mapArray.elems, $size2, 0);
        if ((($mapArray.elems != $!jf_customMapArray.elems) || ($mapArray[0].elems != $!jf_customMapArray[0].elems))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Array Incorrect'));
        }
        self;
    }
    method copyMapIntoCustomMap_0() {
        my $mapArray = $!jf_raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0();
        my $startIndex2 = JR.i32($mapArray[0].elems - 1);
        {
            my $index = JR.i32($mapArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            {
                my $index2 = $startIndex2;
                loop (; ($index2 >= 0); JR.inc('INT', $index2, -1)) {
                $!jf_customMapArray[$index][$index2] = self.getCustomType_3($index2, $index, $mapArray[$index][$index2]);
            }
            }
        }
        }
    }
    method getCustomType_3($column is copy, $row is copy, $currentType is copy) {
        my $emptyType = $!jf_geographicMapCellTypeFactory.getEmptyType_0();
        my $geographicMapCellPositionFactory = $!jf_raceTrackGeographicMap.getGeographicMapCellPositionFactory_0();
        my $cellPosition = $geographicMapCellPositionFactory.getAt_2($column, $row);
        if ($!jf_dropCellPositionHistory.isCellPositionWithDrop_1($cellPosition)) {
            my $layer = $!jf_dropCellPositionHistory.getLayerInterface_1($cellPosition);
            if ((JR.same($layer, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER))) {
                return $emptyType;
            }
            my $rtsLayer = $layer;
            if ((!(($rtsLayer.getType_0() == JR.c('org::allbinary::game::layer::waypoint::WaypointLayer').getStaticType_0())))) {
                return $emptyType;
            }
        }
        return $currentType;
    }
    method getCustomMapArray_0() {
        return $!jf_customMapArray;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator', org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator);

