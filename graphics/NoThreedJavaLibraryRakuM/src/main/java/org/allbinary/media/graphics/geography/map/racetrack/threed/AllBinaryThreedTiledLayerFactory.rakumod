# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.threed
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryThreedTiledLayerFactory;
my $jsf_AllBinaryThreedTiledLayerFactory__instance = Any;

class org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryThreedTiledLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryThreedTiledLayerFactory;
        $jci_AllBinaryThreedTiledLayerFactory = True;
        $jsf_AllBinaryThreedTiledLayerFactory__instance = JR.c('org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory').new.jinit_AllBinaryThreedTiledLayerFactory_0();
    }
    method jsget_instance() is rw { $jci_AllBinaryThreedTiledLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory.jclinit; $jsf_AllBinaryThreedTiledLayerFactory__instance }

    method initFields_AllBinaryThreedTiledLayerFactory() {
        self;
    }

    method jinit_AllBinaryThreedTiledLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryThreedTiledLayerFactory();
        self;
    }
    method getInstance_0() {
        $jci_AllBinaryThreedTiledLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory.jclinit;
        return $jsf_AllBinaryThreedTiledLayerFactory__instance;
    }
    method getInstance_2($raceTrackInfo is copy, $raceTrackData is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Threed'));
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory', org::allbinary::media::graphics::geography::map::racetrack::threed::AllBinaryThreedTiledLayerFactory);

