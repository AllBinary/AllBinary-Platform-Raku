# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
my $jci_UnitWaypointStrings;
my $jsf_UnitWaypointStrings__instance = Any;

class org::allbinary::game::layer::unit::UnitWaypointStrings is java::lang::Object {
    has $.jf_PATHING is rw = Any;
    has $.jf_WANDERING is rw = Any;
    has $.jf_THINKING is rw = Any;
    has $.jf_THINKING_ABOUT_TARGET is rw = Any;
    has $.jf_TARGET is rw = Any;
    has $.jf_KILL is rw = Any;
    has $.jf_STOP is rw = Any;
    has $.jf_WAYPOINT_DESTROYED_SHORT is rw = Any;
    has $.jf_WAYPOINT_DESTROYED is rw = Any;
    has $.jf_ALL_VISITED_SHORT is rw = Any;
    has $.jf_ALL_VISITED is rw = Any;
    has $.jf_ALREADY_THERE_SHORT is rw = Any;
    has $.jf_ALREADY_THERE is rw = Any;
    has $.jf_NEXT_PATH_NODE is rw = Any;
    has $.jf__ALL_VISITED_SHORT is rw = Any;
    has $.jf__ALREADY_THERE_SHORT is rw = Any;
    has $.jf_VISITED_MOST_OF_THE_PATH is rw = Any;
    has $.jf_RETURNING_AS_WAYPOINT_PATH_LIST is rw = Any;

    submethod TWEAK() { $jci_UnitWaypointStrings or org::allbinary::game::layer::unit::UnitWaypointStrings.jclinit; }

    method jclinit() {
        return if $jci_UnitWaypointStrings;
        $jci_UnitWaypointStrings = True;
        $jsf_UnitWaypointStrings__instance = JR.c('org::allbinary::game::layer::unit::UnitWaypointStrings').new.jinit_UnitWaypointStrings_0();
    }
    method jsget_instance() is rw { $jci_UnitWaypointStrings or org::allbinary::game::layer::unit::UnitWaypointStrings.jclinit; $jsf_UnitWaypointStrings__instance }

    method initFields_UnitWaypointStrings() {
        $!jf_PATHING = 'Pathing';
        $!jf_WANDERING = 'Order?';
        $!jf_THINKING = 'Thinking';
        $!jf_THINKING_ABOUT_TARGET = 'Hmmm';
        $!jf_TARGET = 'Target';
        $!jf_KILL = 'Kill!';
        $!jf_STOP = 'Stop';
        $!jf_WAYPOINT_DESTROYED_SHORT = 'Uh Oh';
        $!jf_WAYPOINT_DESTROYED = 'Waypoint Destroyed';
        $!jf_ALL_VISITED_SHORT = 'Arrived';
        $!jf_ALL_VISITED = 'All Visited';
        $!jf_ALREADY_THERE_SHORT = 'Again?';
        $!jf_ALREADY_THERE = 'Already There';
        $!jf_NEXT_PATH_NODE = (JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT) ~ JR.s(' Path Node'));
        $!jf__ALL_VISITED_SHORT = ' Arrived';
        $!jf__ALREADY_THERE_SHORT = ' Again?';
        $!jf_VISITED_MOST_OF_THE_PATH = ' visited most of the path';
        $!jf_RETURNING_AS_WAYPOINT_PATH_LIST = ' returning as waypointPathsList was runningWaypointPathList';
        self;
    }

    method jinit_UnitWaypointStrings_0() {
        self.jinit_Object_0();
        self.initFields_UnitWaypointStrings();
        self;
    }
    method getInstance_0() {
        $jci_UnitWaypointStrings or org::allbinary::game::layer::unit::UnitWaypointStrings.jclinit;
        return $jsf_UnitWaypointStrings__instance;
    }
}


JR.register('org::allbinary::game::layer::unit::UnitWaypointStrings', org::allbinary::game::layer::unit::UnitWaypointStrings);

