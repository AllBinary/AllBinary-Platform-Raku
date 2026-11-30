# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap;
my $jci_RaceTrackGeographicMap;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap is org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap {
    has $.jf_customMapGenerator is rw = Any;

    submethod TWEAK() { $jci_RaceTrackGeographicMap or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackGeographicMap;
        $jci_RaceTrackGeographicMap = True;
        org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap.jclinit;
    }

    method initFields_RaceTrackGeographicMap() {
        self;
    }
    method jinit_RaceTrackGeographicMap_7($raceTrackInfo is copy, $raceTrackData is copy, $tiledLayerFactoryInterface is copy, $geographicMapCellPositionFactoryInterface is copy, $geographicMapCellPositionBaseFactory is copy, $geographicMapCellTypeFactory is copy, $customMapGeneratorBaseFactory is copy) {
        self.jinit_BaseRaceTrackGeographicMap_7($raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface.getInstance_2($raceTrackInfo, $raceTrackData), JR.c('org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory').new.jinit_BasicGeographicMapFactory_0().getInstance_5($raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface, $geographicMapCellTypeFactory), $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory);
        self.initFields_RaceTrackGeographicMap();
        $!jf_customMapGenerator = $customMapGeneratorBaseFactory.create_1(self);
        self;
    }
    method getCustomMapGenerator_0() {
        return $!jf_customMapGenerator;
    }
    method isValid_1($geographicMapCellPosition is copy) {
        my $customMapArray = $!jf_customMapGenerator.getCustomMapArray_0();
        if (($geographicMapCellPosition.getColumn_0() >= $customMapArray[0].elems)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Column: ');
            $stringBuffer.appendint_1($geographicMapCellPosition.getColumn_0());
            $stringBuffer.append_1(' not in: ');
            $stringBuffer.appendint_1($customMapArray[0].elems);
            self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
            if (($geographicMapCellPosition.getColumn_0() == $customMapArray[0].elems)) {
                return True;
            } else {
                return False;
            }
        } elsif (($geographicMapCellPosition.getRow_0() > $customMapArray.elems)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Row: ');
            $stringBuffer.appendint_1($geographicMapCellPosition.getRow_0());
            $stringBuffer.append_1(' not in: ');
            $stringBuffer.appendint_1($customMapArray.elems);
            self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
            if (($geographicMapCellPosition.getRow_0() == $customMapArray.elems)) {
                return True;
            } else {
                return False;
            }
        }
        return True;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap);

