# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::WaypointPathRunnableBase;
my $jci_WaypointPathRunnable;

class org::allbinary::game::layer::WaypointPathRunnable is org::allbinary::game::layer::WaypointPathRunnableBase {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_WaypointPathRunnable or org::allbinary::game::layer::WaypointPathRunnable.jclinit; }

    method jclinit() {
        return if $jci_WaypointPathRunnable;
        $jci_WaypointPathRunnable = True;
        org::allbinary::game::layer::WaypointPathRunnableBase.jclinit;
    }

    method initFields_WaypointPathRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_WaypointPathRunnable_0() {
        self.jinit_WaypointPathRunnableBase_0();
        self.initFields_WaypointPathRunnable();
        self;
    }
    method run_0() {
        {
            self.jf_pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(self.jf_pathFindingLayer);
            my $waypointBehavior = self.jf_pathFindingLayer.getWaypointBehavior_0();
            my $geographicMapCellPosition = self.jf_pathFindingLayer.getCurrentGeographicMapCellPosition_0();
            if ((!($geographicMapCellPosition).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Should never be running here'));
            }
            $waypointBehavior.setWaypointPathsList_1(self.jf_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListRunnable_1($geographicMapCellPosition));
            self.jf_pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(self.jf_pathFindingLayer);
            JR.c('java::lang::Thread').sleep_1(JR.arith('PLUS', 15, (JR.arith('MULTIPLY', self.jf_priorityP, 2))));
            CATCH { default {
                my $jcaughtN71611 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71611, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71611;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
            self.setRunning_1(False);
                } else {
                    JR.throw($jcaughtN71611);
                }
            } }
        }
    }
    method isDone_0() {
        return True;
    }
}


JR.register('org::allbinary::game::layer::WaypointPathRunnable', org::allbinary::game::layer::WaypointPathRunnable);

