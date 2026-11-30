# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceTrackRoadsGeographicMapCellHistoryFactory;
my $jsf_RaceTrackRoadsGeographicMapCellHistoryFactory__geographicMapCellHistory = Any;

class org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory is java::lang::Object {

    submethod TWEAK() { $jci_RaceTrackRoadsGeographicMapCellHistoryFactory or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory.jclinit; }

    method jclinit() {
        return if $jci_RaceTrackRoadsGeographicMapCellHistoryFactory;
        $jci_RaceTrackRoadsGeographicMapCellHistoryFactory = True;
        $jsf_RaceTrackRoadsGeographicMapCellHistoryFactory__geographicMapCellHistory = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellHistory').new.jinit_GeographicMapCellHistory_0();
    }
    method jsget_geographicMapCellHistory() is rw { $jci_RaceTrackRoadsGeographicMapCellHistoryFactory or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory.jclinit; $jsf_RaceTrackRoadsGeographicMapCellHistoryFactory__geographicMapCellHistory }

    method initFields_RaceTrackRoadsGeographicMapCellHistoryFactory() {
        self;
    }
    method jinit_RaceTrackRoadsGeographicMapCellHistoryFactory_0() {
        self.jinit_Object_0();
        self.initFields_RaceTrackRoadsGeographicMapCellHistoryFactory();
        self;
    }
    method getInstance_0() {
        $jci_RaceTrackRoadsGeographicMapCellHistoryFactory or org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory.jclinit;
        return $jsf_RaceTrackRoadsGeographicMapCellHistoryFactory__geographicMapCellHistory;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory', org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory);

