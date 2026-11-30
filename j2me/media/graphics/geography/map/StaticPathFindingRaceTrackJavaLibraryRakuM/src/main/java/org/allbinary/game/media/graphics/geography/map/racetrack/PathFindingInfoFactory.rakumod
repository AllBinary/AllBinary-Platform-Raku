# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory;
my $jci_PathFindingInfoFactory;
my $jsf_PathFindingInfoFactory__instance = Any;

class org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory is org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory {

    submethod TWEAK() { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_PathFindingInfoFactory;
        $jci_PathFindingInfoFactory = True;
        org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory.jclinit;
        $jsf_PathFindingInfoFactory__instance = JR.c('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory').new.jinit_PathFindingInfoFactory_0();
    }
    method jsget_instance() is rw { $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit; $jsf_PathFindingInfoFactory__instance }

    method initFields_PathFindingInfoFactory() {
        self;
    }
    method getInstance_0() {
        $jci_PathFindingInfoFactory or org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory.jclinit;
        return $jsf_PathFindingInfoFactory__instance;
    }
    method jinit_PathFindingInfoFactory_0() {
        self.jinit_BasePathFindingInfoFactory_0();
        self.initFields_PathFindingInfoFactory();
        self;
    }
    method getInstancePathFindingInfo_2($geographicMapInterface is copy, $graphArray is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($commonStrings.jf_START, self, $commonStrings.jf_GET_INSTANCE);
        my $pathFindingInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo').new.jinit_PathFindingInfo_3(JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase').new.jinit_PathFindingNodeCostInfoFactoryBase_0(), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1), JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1));
        JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory').getInstance_0().init_0();
        self.init_3($geographicMapInterface, $pathFindingInfo, $graphArray);
        return $pathFindingInfo;
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory', org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory);

