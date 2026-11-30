# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_AssignWaypointsUtil;
my $jsf_AssignWaypointsUtil__instance = Any;

class org::allbinary::game::input::form::AssignWaypointsUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_WAYPOINT_EVENT is rw = Any;

    submethod TWEAK() { $jci_AssignWaypointsUtil or org::allbinary::game::input::form::AssignWaypointsUtil.jclinit; }

    method jclinit() {
        return if $jci_AssignWaypointsUtil;
        $jci_AssignWaypointsUtil = True;
        $jsf_AssignWaypointsUtil__instance = JR.c('org::allbinary::game::input::form::AssignWaypointsUtil').new.jinit_AssignWaypointsUtil_0();
    }
    method jsget_instance() is rw { $jci_AssignWaypointsUtil or org::allbinary::game::input::form::AssignWaypointsUtil.jclinit; $jsf_AssignWaypointsUtil__instance }

    method initFields_AssignWaypointsUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_WAYPOINT_EVENT = JR.c('org::allbinary::game::layer::RTSLayerEvent').new.jinit_RTSLayerEvent_1(JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER);
        self;
    }

    method jinit_AssignWaypointsUtil_0() {
        self.jinit_Object_0();
        self.initFields_AssignWaypointsUtil();
        self;
    }
    method getInstance_0() {
        $jci_AssignWaypointsUtil or org::allbinary::game::input::form::AssignWaypointsUtil.jclinit;
        return $jsf_AssignWaypointsUtil__instance;
    }
    method set_2($unitLayer is copy, $ownerAdvancedRTSGameLayer is copy) {
        {
            my $list = $ownerAdvancedRTSGameLayer.getWaypointBehavior_0().getOwnedWaypointList_0();
            my $unitWaypointBehavior = $unitLayer.getWaypointBehavior_0();
            {
                my $index = JR.i32($list.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                my $ownedWaypointLayer = $list.get_1($index);
                $!jf_WAYPOINT_EVENT.setRtsLayer_1($ownedWaypointLayer);
                $unitWaypointBehavior.onWaypointEvent_1($!jf_WAYPOINT_EVENT);
            }
            }
            my $waypointLayer = JR.c('org::allbinary::game::input::form::PrimaryWaypointHelper').getInstance_0().getWaypointLayer_0();
            if ((!JR.same($waypointLayer, JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER))) {
                $!jf_WAYPOINT_EVENT.setRtsLayer_1($waypointLayer);
                $unitWaypointBehavior.onWaypointEvent_1($!jf_WAYPOINT_EVENT);
            }
            CATCH { default {
                my $jcaughtN79029 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79029, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79029;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'set', $e);
                } else {
                    JR.throw($jcaughtN79029);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::input::form::AssignWaypointsUtil', org::allbinary::game::input::form::AssignWaypointsUtil);

