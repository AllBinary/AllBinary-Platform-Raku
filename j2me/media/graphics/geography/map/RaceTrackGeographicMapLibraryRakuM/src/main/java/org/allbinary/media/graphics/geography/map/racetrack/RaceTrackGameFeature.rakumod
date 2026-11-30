# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::GameFeature;
my $jci_RaceTrackGameFeature;
my $jsf_RaceTrackGameFeature__MINI_MAP = Any;
my $jsf_RaceTrackGameFeature__AUTO_FINISH_AI = Any;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature is org::allbinary::game::configuration::feature::GameFeature {

    submethod TWEAK() { $jci_RaceTrackGameFeature or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackGameFeature;
        $jci_RaceTrackGameFeature = True;
        org::allbinary::game::configuration::feature::GameFeature.jclinit;
        $jsf_RaceTrackGameFeature__MINI_MAP = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature').new.jinit_RaceTrackGameFeature_1('Mini Map');
        $jsf_RaceTrackGameFeature__AUTO_FINISH_AI = JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature').new.jinit_RaceTrackGameFeature_1('Auto Finish AI');
    }
    method jsget_MINI_MAP() is rw { $jci_RaceTrackGameFeature or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature.jclinit; $jsf_RaceTrackGameFeature__MINI_MAP }
    method jsget_AUTO_FINISH_AI() is rw { $jci_RaceTrackGameFeature or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature.jclinit; $jsf_RaceTrackGameFeature__AUTO_FINISH_AI }

    method initFields_RaceTrackGameFeature() {
        self;
    }
    method jinit_RaceTrackGameFeature_1($name is copy) {
        self.jinit_GameFeature_1($name);
        self.initFields_RaceTrackGameFeature();
        self;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGameFeature);

