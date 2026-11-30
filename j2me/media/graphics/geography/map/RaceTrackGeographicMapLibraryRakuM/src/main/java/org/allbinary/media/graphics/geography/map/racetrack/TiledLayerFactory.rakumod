# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_TiledLayerFactory;

class org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory is java::lang::Object {

    submethod TWEAK() { $jci_TiledLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_TiledLayerFactory;
        $jci_TiledLayerFactory = True;
    }

    method initFields_TiledLayerFactory() {
        self;
    }

    method jinit_TiledLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_TiledLayerFactory();
        self;
    }
    method getInstance_1($raceTrackData is copy) {
        my $mapArray = $raceTrackData.getMapArray_0();
        return JR.c('javax::microedition::lcdui::game::TiledLayer').new.jinit_TiledLayer_5($mapArray[0].elems, $mapArray.elems, $raceTrackData.getTileSetImage_0(), $raceTrackData.getCellWidth_0(), $raceTrackData.getCellHeight_0());
    }
    method getMiniInstance_1($raceTrackData is copy) {
        my $mapArray = $raceTrackData.getMapArray_0();
        return JR.c('javax::microedition::lcdui::game::TiledLayer').new.jinit_TiledLayer_5($mapArray[0].elems, $mapArray.elems, $raceTrackData.getMiniTileSetImage_0(), $raceTrackData.getMiniCellWidth_0(), $raceTrackData.getMiniCellHeight_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory', org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory);

