# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface;
my $jci_AllBinaryTiledLayerFactory;

class org::allbinary::game::layer::AllBinaryTiledLayerFactory is java::lang::Object does org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface {

    submethod TWEAK() { $jci_AllBinaryTiledLayerFactory or org::allbinary::game::layer::AllBinaryTiledLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryTiledLayerFactory;
        $jci_AllBinaryTiledLayerFactory = True;
    }

    method initFields_AllBinaryTiledLayerFactory() {
        self;
    }

    method jinit_AllBinaryTiledLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryTiledLayerFactory();
        self;
    }
    method getInstance_2($raceTrackInfo is copy, $raceTrackData is copy) {
        my $allbinaryTiledLayer = Any;
        my $tiledLayer = JR.c('org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory').new.jinit_TiledLayerFactory_0().getInstance_1($raceTrackData);
        $allbinaryTiledLayer = JR.c('org::allbinary::game::layer::AllBinaryJ2METiledLayer').new.jinit_AllBinaryJ2METiledLayer_4($raceTrackData.getId_0(), $tiledLayer, $raceTrackData.getMapArray_0(), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED.intValue_0());
        $allbinaryTiledLayer.setCells_1($raceTrackData.getMapArray_0());
        return $allbinaryTiledLayer;
    }
    method getMiniInstance_1($raceTrackData is copy) {
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $tiledLayer = JR.c('org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory').new.jinit_TiledLayerFactory_0().getMiniInstance_1($raceTrackData);
        my $allbinaryTiledLayer = JR.c('org::allbinary::game::layer::AllBinaryJ2METiledLayer').new.jinit_AllBinaryJ2METiledLayer_4($smallIntegerSingletonFactory.getAt_1(JR.i32(JR.i32($raceTrackData.getId_0().intValue_0() + 100) + 1)), $tiledLayer, $raceTrackData.getMapArray_0(), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED.intValue_0());
        $allbinaryTiledLayer.setCells_1($raceTrackData.getMapArray_0());
        return $allbinaryTiledLayer;
    }
}


JR.register('org::allbinary::game::layer::AllBinaryTiledLayerFactory', org::allbinary::game::layer::AllBinaryTiledLayerFactory);

