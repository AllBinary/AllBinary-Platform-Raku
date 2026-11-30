# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RTSGameStrings;
my $jsf_RTSGameStrings__instance = Any;

class org::allbinary::game::layer::RTSGameStrings is java::lang::Object {
    has $.jf_DRAG_TO_SPOT is rw = Any;
    has $.jf_NOT_YOURS is rw = Any;
    has $.jf_NEW_UNIT is rw = Any;
    has $.jf_NEW_WAYPOINT is rw = Any;
    has $.jf_BUILDING is rw = Any;
    has $.jf_UPGRADE is rw = Any;
    has $.jf_DOWNGRADE is rw = Any;
    has $.jf_NO_MONEY is rw = Any;
    has $.jf_SPOT_TAKEN is rw = Any;
    has $.jf_BUILDING_COLLISION is rw = Any;
    has $.jf_STRUCTURE_TO_CLOSE is rw = Any;
    has $.jf_MAP_EDGE is rw = Any;
    has $.jf_ROAD_COLLISION is rw = Any;
    has $.jf_SELECT_BUILD_SPOT is rw = Any;
    has $.jf_BUILD_ON_PATH is rw = Any;
    has $.jf_DRAGGABLE is rw = Any;

    submethod TWEAK() { $jci_RTSGameStrings or org::allbinary::game::layer::RTSGameStrings.jclinit; }

    method jclinit() {
        return if $jci_RTSGameStrings;
        $jci_RTSGameStrings = True;
        $jsf_RTSGameStrings__instance = JR.c('org::allbinary::game::layer::RTSGameStrings').new.jinit_RTSGameStrings_0();
    }
    method jsget_instance() is rw { $jci_RTSGameStrings or org::allbinary::game::layer::RTSGameStrings.jclinit; $jsf_RTSGameStrings__instance }

    method initFields_RTSGameStrings() {
        $!jf_DRAG_TO_SPOT = 'Please Drag';
        $!jf_NOT_YOURS = 'Not Yours';
        $!jf_NEW_UNIT = 'New Unit';
        $!jf_NEW_WAYPOINT = 'New Waypoint';
        $!jf_BUILDING = 'Building';
        $!jf_UPGRADE = 'Upgrading';
        $!jf_DOWNGRADE = 'Downgrading';
        $!jf_NO_MONEY = 'Not Enough Money';
        $!jf_SPOT_TAKEN = 'Spot Taken';
        $!jf_BUILDING_COLLISION = 'Building Collision';
        $!jf_STRUCTURE_TO_CLOSE = 'Building To Close';
        $!jf_MAP_EDGE = 'Map Edge';
        $!jf_ROAD_COLLISION = 'Road Collision';
        $!jf_SELECT_BUILD_SPOT = 'Select Build Spot';
        $!jf_BUILD_ON_PATH = 'Not On Path';
        $!jf_DRAGGABLE = 'Draggable';
        self;
    }

    method jinit_RTSGameStrings_0() {
        self.jinit_Object_0();
        self.initFields_RTSGameStrings();
        self;
    }
    method getInstance_0() {
        $jci_RTSGameStrings or org::allbinary::game::layer::RTSGameStrings.jclinit;
        return $jsf_RTSGameStrings__instance;
    }
}


JR.register('org::allbinary::game::layer::RTSGameStrings', org::allbinary::game::layer::RTSGameStrings);

