# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::WaypointPathRunnableBase;
need org::allbinary::thread::ARunnable;
need org::allbinary::thread::ARunnable;
need org::allbinary::thread::ARunnable;
need org::allbinary::thread::ARunnable;
my $jci_MultipassWaypointPathRunnable;
my $jci_MultipassWaypointPathRunnable_FirstRunnable;
my $jci_MultipassWaypointPathRunnable_SecondRunnable;
my $jci_MultipassWaypointPathRunnable_EndRunnable;
my $jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1;

class org::allbinary::game::layer::MultipassWaypointPathRunnable is org::allbinary::game::layer::WaypointPathRunnableBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;
    has $.jf_multipassState is rw = Any;
    has $.jf_done is rw = False;
    has $.jf_list is rw = Any;
    has $.jf_pathFindingInfo is rw = Any;
    has $.jf_FIRST_RUNNABLE is rw = Any;
    has $.jf_SECOND_RUNNABLE is rw = Any;
    has $.jf_END_RUNNABLE is rw = Any;
    has $.jf_ALREADY_ENDED_RUNNABLE is rw = Any;
    has $.jf_currentPassRunnable is rw = Any;

    submethod TWEAK() { $jci_MultipassWaypointPathRunnable or org::allbinary::game::layer::MultipassWaypointPathRunnable.jclinit; }

    method jclinit() {
        return if $jci_MultipassWaypointPathRunnable;
        $jci_MultipassWaypointPathRunnable = True;
        org::allbinary::game::layer::WaypointPathRunnableBase.jclinit;
    }

    method initFields_MultipassWaypointPathRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        $!jf_multipassState = JR.c('org::allbinary::media::graphics::geography::pathfinding::MultipassState').new.jinit_MultipassState_0();
        $!jf_done = False;
        $!jf_list = $!jf_basicArrayListUtil.getImmutableInstance_0();
        $!jf_pathFindingInfo = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $!jf_FIRST_RUNNABLE = JR.c('org::allbinary::game::layer::MultipassWaypointPathRunnable_FirstRunnable').new.jinit_MultipassWaypointPathRunnable_FirstRunnable_1(self);
        $!jf_SECOND_RUNNABLE = JR.c('org::allbinary::game::layer::MultipassWaypointPathRunnable_SecondRunnable').new.jinit_MultipassWaypointPathRunnable_SecondRunnable_1(self);
        $!jf_END_RUNNABLE = JR.c('org::allbinary::game::layer::MultipassWaypointPathRunnable_EndRunnable').new.jinit_MultipassWaypointPathRunnable_EndRunnable_1(self);
        $!jf_ALREADY_ENDED_RUNNABLE = JR.c('org::allbinary::game::layer::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1').new.jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0();
        $!jf_currentPassRunnable = $!jf_FIRST_RUNNABLE;
        self;
    }
    method jinit_MultipassWaypointPathRunnable_0() {
        self.jinit_WaypointPathRunnableBase_0();
        self.initFields_MultipassWaypointPathRunnable();
        self;
    }
    method setRunning_1($isRunning is copy) {
        self.jf_runningP = $isRunning;
        if (self.jf_runningP) {
            self.reset_0();
            $!jf_done = False;
        }
    }
    method run_0() {
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            $!jf_currentPassRunnable.run_0();
            CATCH { default {
                my $jcaughtN72264 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72264, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72264;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
            self.setRunning_1(False);
                } else {
                    JR.throw($jcaughtN72264);
                }
            } }
        }
    }
    method reset2_0() {
        $!jf_multipassState.jf_step = 0;
        $!jf_multipassState.jf_iteration = 0;
        $!jf_multipassState.jf_iteration2 = 0;
        $!jf_pathFindingInfo = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method finish_0() {
        self.reset2_0();
        $!jf_currentPassRunnable = $!jf_ALREADY_ENDED_RUNNABLE;
        $!jf_done = True;
    }
    method isDone_0() {
        return $!jf_done;
    }
    method reset_0() {
        self.reset2_0();
        $!jf_currentPassRunnable = $!jf_FIRST_RUNNABLE;
        $!jf_done = False;
    }
    method processFirstRunnable_0() {
        {
            self.jf_pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(self.jf_pathFindingLayer);
            self.reset2_0();
            my $geographicMapCellPosition = self.jf_pathFindingLayer.getCurrentGeographicMapCellPosition_0();
            if ((!($geographicMapCellPosition).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Should never be running here'));
            }
            $!jf_pathFindingInfo = self.jf_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathFindingInfo_1($geographicMapCellPosition);
            my $localPathFindingInfo = $!jf_pathFindingInfo;
            $!jf_list = self.jf_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3($geographicMapCellPosition, $localPathFindingInfo, $!jf_multipassState);
            if ((!JR.same($!jf_list, $!jf_basicArrayListUtil.getImmutableInstance_0()))) {
                $!jf_END_RUNNABLE.run_0();
            } else {
                $!jf_currentPassRunnable = $!jf_SECOND_RUNNABLE;
            }
            CATCH { default {
                my $jcaughtN72925 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72925, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72925;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
            self.setRunning_1(False);
            self.finish_0();
                } else {
                    JR.throw($jcaughtN72925);
                }
            } }
        }
    }
    method processSecondRunnable_0() {
        {
            my $geographicMapCellPosition = self.jf_pathFindingLayer.getCurrentGeographicMapCellPosition_0();
            my $localPathFindingInfo = $!jf_pathFindingInfo;
            $!jf_list = self.jf_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3($geographicMapCellPosition, $localPathFindingInfo, $!jf_multipassState);
            if ((!JR.same($!jf_list, $!jf_basicArrayListUtil.getImmutableInstance_0()))) {
                $!jf_END_RUNNABLE.run_0();
            }
            CATCH { default {
                my $jcaughtN73634 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73634, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73634;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
            self.setRunning_1(False);
            self.finish_0();
                } else {
                    JR.throw($jcaughtN73634);
                }
            } }
        }
    }
    method processEndRunnable_0() {
        {
            my $waypointBehavior = self.jf_pathFindingLayer.getWaypointBehavior_0();
            $waypointBehavior.setWaypointPathsList_1($!jf_list);
            self.jf_pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(self.jf_pathFindingLayer);
            CATCH { default {
                my $jcaughtN74129 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74129, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74129;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
            self.setRunning_1(False);
                } else {
                    JR.throw($jcaughtN74129);
                }
            } }
        }
        self.finish_0();
    }
}

class org::allbinary::game::layer::MultipassWaypointPathRunnable_FirstRunnable is org::allbinary::thread::ARunnable {
    has $.jf_multipassWaypointPathRunnable is rw = Any;

    submethod TWEAK() { $jci_MultipassWaypointPathRunnable_FirstRunnable or org::allbinary::game::layer::MultipassWaypointPathRunnable_FirstRunnable.jclinit; }

    method jclinit() {
        return if $jci_MultipassWaypointPathRunnable_FirstRunnable;
        $jci_MultipassWaypointPathRunnable_FirstRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_MultipassWaypointPathRunnable_FirstRunnable() {
        self;
    }
        method jinit_MultipassWaypointPathRunnable_FirstRunnable_1($multipassWaypointPathRunnable is copy) {
            self.jinit_ARunnable_0();
            self.initFields_MultipassWaypointPathRunnable_FirstRunnable();
            $!jf_multipassWaypointPathRunnable = $multipassWaypointPathRunnable;
            self;
        }
        method run_0() {
            $!jf_multipassWaypointPathRunnable.processFirstRunnable_0();
        }
}

class org::allbinary::game::layer::MultipassWaypointPathRunnable_SecondRunnable is org::allbinary::thread::ARunnable {
    has $.jf_multipassWaypointPathRunnable is rw = Any;

    submethod TWEAK() { $jci_MultipassWaypointPathRunnable_SecondRunnable or org::allbinary::game::layer::MultipassWaypointPathRunnable_SecondRunnable.jclinit; }

    method jclinit() {
        return if $jci_MultipassWaypointPathRunnable_SecondRunnable;
        $jci_MultipassWaypointPathRunnable_SecondRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_MultipassWaypointPathRunnable_SecondRunnable() {
        self;
    }
        method jinit_MultipassWaypointPathRunnable_SecondRunnable_1($multipassWaypointPathRunnable is copy) {
            self.jinit_ARunnable_0();
            self.initFields_MultipassWaypointPathRunnable_SecondRunnable();
            $!jf_multipassWaypointPathRunnable = $multipassWaypointPathRunnable;
            self;
        }
        method run_0() {
            $!jf_multipassWaypointPathRunnable.processSecondRunnable_0();
        }
}

class org::allbinary::game::layer::MultipassWaypointPathRunnable_EndRunnable is org::allbinary::thread::ARunnable {
    has $.jf_multipassWaypointPathRunnable is rw = Any;

    submethod TWEAK() { $jci_MultipassWaypointPathRunnable_EndRunnable or org::allbinary::game::layer::MultipassWaypointPathRunnable_EndRunnable.jclinit; }

    method jclinit() {
        return if $jci_MultipassWaypointPathRunnable_EndRunnable;
        $jci_MultipassWaypointPathRunnable_EndRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_MultipassWaypointPathRunnable_EndRunnable() {
        self;
    }
        method jinit_MultipassWaypointPathRunnable_EndRunnable_1($multipassWaypointPathRunnable is copy) {
            self.jinit_ARunnable_0();
            self.initFields_MultipassWaypointPathRunnable_EndRunnable();
            $!jf_multipassWaypointPathRunnable = $multipassWaypointPathRunnable;
            self;
        }
        method run_0() {
            $!jf_multipassWaypointPathRunnable.processEndRunnable_0();
        }
}

class org::allbinary::game::layer::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 is org::allbinary::thread::ARunnable {

    submethod TWEAK() { $jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 or org::allbinary::game::layer::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1.jclinit; }

    method jclinit() {
        return if $jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1;
        $jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1() {
        self;
    }
        method jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0() {
            self.jinit_ARunnable_0();
            self.initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1();
            self;
        }
        method run_0() {
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
        }
}


JR.register('org::allbinary::game::layer::MultipassWaypointPathRunnable', org::allbinary::game::layer::MultipassWaypointPathRunnable);
JR.register('org::allbinary::game::layer::MultipassWaypointPathRunnable_FirstRunnable', org::allbinary::game::layer::MultipassWaypointPathRunnable_FirstRunnable);
JR.register('org::allbinary::game::layer::MultipassWaypointPathRunnable_SecondRunnable', org::allbinary::game::layer::MultipassWaypointPathRunnable_SecondRunnable);
JR.register('org::allbinary::game::layer::MultipassWaypointPathRunnable_EndRunnable', org::allbinary::game::layer::MultipassWaypointPathRunnable_EndRunnable);
JR.register('org::allbinary::game::layer::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1', org::allbinary::game::layer::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1);

