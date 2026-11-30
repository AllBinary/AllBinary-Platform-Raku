# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter;
my $jci_DynamicRaceTracksPathPrinter;

class org::allbinary::game::media::graphics::geography::map::racetrack::DynamicRaceTracksPathPrinter is org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DynamicRaceTracksPathPrinter or org::allbinary::game::media::graphics::geography::map::racetrack::DynamicRaceTracksPathPrinter.jclinit; }

    method jclinit() {
        return if $jci_DynamicRaceTracksPathPrinter;
        $jci_DynamicRaceTracksPathPrinter = True;
        org::allbinary::media::graphics::geography::map::racetrack::RaceTracksPathPrinter.jclinit;
    }

    method initFields_DynamicRaceTracksPathPrinter() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_DynamicRaceTracksPathPrinter_0() {
        self.jinit_RaceTracksPathPrinter_0();
        self.initFields_DynamicRaceTracksPathPrinter();
        self;
    }
    method printAllPaths_3($raceTrackGeographicMapInterfaceFactoryInterface is copy, $pathFindingInfo is copy, $size is copy) {
        {
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $geographicMapInterface = $raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance_1(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1($index));
                my $list = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathGenerator').getInstance_0().createList_4($geographicMapInterface, JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory').getInstance_0(), $pathFindingInfo, 10);
                JR.c('java::lang::System').jsget_out.println_1((JR.s('Track ') ~ JR.str($index)));
                self.printPaths_1($list);
            }
            }
            CATCH { default {
                my $jcaughtN70577 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70577, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70577;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN70577);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::media::graphics::geography::map::racetrack::DynamicRaceTracksPathPrinter', org::allbinary::game::media::graphics::geography::map::racetrack::DynamicRaceTracksPathPrinter);

