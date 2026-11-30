# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGeographicMapFactory;

class org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory is java::lang::Object {

    submethod TWEAK() { $jci_BasicGeographicMapFactory or org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGeographicMapFactory;
        $jci_BasicGeographicMapFactory = True;
    }

    method initFields_BasicGeographicMapFactory() {
        self;
    }

    method jinit_BasicGeographicMapFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicGeographicMapFactory();
        self;
    }
    method getInstance_5($raceTrackInfo is copy, $raceTrackData is copy, $tiledLayerFactoryInterface is copy, $geographicMapCellPositionFactoryInterface is copy, $geographicMapCellTypeFactory is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMap').new.jinit_BasicGeographicMap_9(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(JR.i32(JR.i32($raceTrackInfo.getId_0().intValue_0() + 100) + 1)), $raceTrackInfo.getName_0(), $raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), $tiledLayerFactoryInterface.getMiniInstance_1($raceTrackData), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_CLEAR_COLOR, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_CLEAR_COLOR, $geographicMapCellPositionFactoryInterface, JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory').new.jinit_GeographicMapCellPositionBaseFactory_0(), $geographicMapCellTypeFactory);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory', org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory);

