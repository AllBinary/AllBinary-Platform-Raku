# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_FinalPositionRaceTrackFactory;
my $jsf_FinalPositionRaceTrackFactory__FIRST_POSITION = 1;
my $jsf_FinalPositionRaceTrackFactory__index = 0;

class org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory is java::lang::Object {

    submethod TWEAK() { $jci_FinalPositionRaceTrackFactory or org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory.jclinit; }

    method jclinit() {
        return if $jci_FinalPositionRaceTrackFactory;
        $jci_FinalPositionRaceTrackFactory = True;
        $jsf_FinalPositionRaceTrackFactory__index = $jsf_FinalPositionRaceTrackFactory__FIRST_POSITION;
    }
    method jsget_FIRST_POSITION() is rw { $jci_FinalPositionRaceTrackFactory or org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory.jclinit; $jsf_FinalPositionRaceTrackFactory__FIRST_POSITION }
    method jsget_index() is rw { $jci_FinalPositionRaceTrackFactory or org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory.jclinit; $jsf_FinalPositionRaceTrackFactory__index }

    method initFields_FinalPositionRaceTrackFactory() {
        self;
    }
    method jinit_FinalPositionRaceTrackFactory_0() {
        self.jinit_Object_0();
        self.initFields_FinalPositionRaceTrackFactory();
        self;
    }
    method getInstance_0() {
        $jci_FinalPositionRaceTrackFactory or org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory.jclinit;
        return JR.postInc('INT', $jsf_FinalPositionRaceTrackFactory__index, 1);
    }
    method reset_0() {
        $jci_FinalPositionRaceTrackFactory or org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory.jclinit;
        $jsf_FinalPositionRaceTrackFactory__index = $jsf_FinalPositionRaceTrackFactory__FIRST_POSITION;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory', org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory);

