# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomMapGeneratorBaseFactory;
my $jsf_CustomMapGeneratorBaseFactory__instance = Any;

class org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory is java::lang::Object {

    submethod TWEAK() { $jci_CustomMapGeneratorBaseFactory or org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomMapGeneratorBaseFactory;
        $jci_CustomMapGeneratorBaseFactory = True;
        $jsf_CustomMapGeneratorBaseFactory__instance = JR.c('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory').new.jinit_CustomMapGeneratorBaseFactory_0();
    }
    method jsget_instance() is rw { $jci_CustomMapGeneratorBaseFactory or org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory.jclinit; $jsf_CustomMapGeneratorBaseFactory__instance }

    method initFields_CustomMapGeneratorBaseFactory() {
        self;
    }
    method getInstance_0() {
        $jci_CustomMapGeneratorBaseFactory or org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory.jclinit;
        return $jsf_CustomMapGeneratorBaseFactory__instance;
    }
    method jinit_CustomMapGeneratorBaseFactory_0() {
        self.jinit_Object_0();
        self.initFields_CustomMapGeneratorBaseFactory();
        self;
    }
    method create_1($raceTrackGeographicMap is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase').new.jinit_CustomMapGeneratorBase_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory', org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory);

