# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory;
my $jci_CustomMapGeneratorFactory;

class org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorFactory is org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory {

    submethod TWEAK() { $jci_CustomMapGeneratorFactory or org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomMapGeneratorFactory;
        $jci_CustomMapGeneratorFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory.jclinit;
    }

    method initFields_CustomMapGeneratorFactory() {
        self;
    }

    method jinit_CustomMapGeneratorFactory_0() {
        self.jinit_CustomMapGeneratorBaseFactory_0();
        self.initFields_CustomMapGeneratorFactory();
        self;
    }
    method create_1($raceTrackGeographicMap is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator').new.jinit_CustomMapGenerator_1($raceTrackGeographicMap);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorFactory', org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorFactory);

