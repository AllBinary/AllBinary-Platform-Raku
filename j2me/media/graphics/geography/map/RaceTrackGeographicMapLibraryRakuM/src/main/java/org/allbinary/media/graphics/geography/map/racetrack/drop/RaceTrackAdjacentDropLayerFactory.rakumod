# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackAdjacentDropLayerFactory;
my $jsf_RaceTrackAdjacentDropLayerFactory__DROP_LAYER_FACTORY = Any;

class org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory is java::lang::Object {
    has $.jf_list is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_RaceTrackAdjacentDropLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackAdjacentDropLayerFactory;
        $jci_RaceTrackAdjacentDropLayerFactory = True;
        $jsf_RaceTrackAdjacentDropLayerFactory__DROP_LAYER_FACTORY = JR.c('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory').new.jinit_RaceTrackAdjacentDropLayerFactory_0();
    }
    method jsget_DROP_LAYER_FACTORY() is rw { $jci_RaceTrackAdjacentDropLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory.jclinit; $jsf_RaceTrackAdjacentDropLayerFactory__DROP_LAYER_FACTORY }

    method initFields_RaceTrackAdjacentDropLayerFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_RaceTrackAdjacentDropLayerFactory_0() {
        self.jinit_Object_0();
        self.initFields_RaceTrackAdjacentDropLayerFactory();
        self;
    }
    method clear_0() {
        $!jf_list.clear_0();
    }
    method getInstance_0() {
        $jci_RaceTrackAdjacentDropLayerFactory or org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory.jclinit;
        return $jsf_RaceTrackAdjacentDropLayerFactory__DROP_LAYER_FACTORY;
    }
    method getSize_0() {
        return $!jf_list.size_0();
    }
    method getRandomInstance_0() {
        return $!jf_basicArrayListUtil.getRandom_1($!jf_list);
    }
    method add_1($layerInterfaceFactoryInterface is copy) {
        $!jf_list.add_1($layerInterfaceFactoryInterface);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory', org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory);

