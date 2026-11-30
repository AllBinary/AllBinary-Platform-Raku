# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
my $jci_WaypointCellPositionHistory;
my $jsf_WaypointCellPositionHistory__SINGLETON = Any;

class org::allbinary::game::layer::waypoint::WaypointCellPositionHistory is java::lang::Object {
    has $.jf_positionList is rw = Any;
    has $.jf_layerList is rw = Any;

    submethod TWEAK() { $jci_WaypointCellPositionHistory or org::allbinary::game::layer::waypoint::WaypointCellPositionHistory.jclinit; }

    method jclinit() {
        return if $jci_WaypointCellPositionHistory;
        $jci_WaypointCellPositionHistory = True;
        $jsf_WaypointCellPositionHistory__SINGLETON = JR.c('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory').new.jinit_WaypointCellPositionHistory_0();
    }
    method jsget_SINGLETON() is rw { $jci_WaypointCellPositionHistory or org::allbinary::game::layer::waypoint::WaypointCellPositionHistory.jclinit; $jsf_WaypointCellPositionHistory__SINGLETON }

    method initFields_WaypointCellPositionHistory() {
        $!jf_positionList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_layerList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_WaypointCellPositionHistory_0() {
        self.jinit_Object_0();
        self.initFields_WaypointCellPositionHistory();
        self;
    }
    method getInstance_0() {
        $jci_WaypointCellPositionHistory or org::allbinary::game::layer::waypoint::WaypointCellPositionHistory.jclinit;
        return $jsf_WaypointCellPositionHistory__SINGLETON;
    }
    method add_2($cellPosition is copy, $layerInterface is copy) {
        $!jf_positionList.add_1($cellPosition);
        $!jf_layerList.add_1($layerInterface);
    }
    method addList_2($list is copy, $layerInterface is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            self.add_2($list.get_1($index), $layerInterface);
        }
        }
    }
    method remove_1($cellPosition is copy) {
        my $index = $!jf_positionList.indexOf_1($cellPosition);
        if (($index >= 0)) {
            $!jf_positionList.removeAt_1($index);
            $!jf_layerList.removeAt_1($index);
        }
    }
    method removeLayer_1($layerInterface is copy) {
        my $index = 0;
        while (($index != JR.i32(-1))) {
            $index = $!jf_layerList.indexOf_1($layerInterface);
            if (($index >= 0)) {
                $!jf_positionList.removeAt_1($index);
                $!jf_layerList.removeAt_1($index);
            }
        }
    }
    method clear_0() {
        $!jf_positionList.clear_0();
        $!jf_layerList.clear_0();
    }
    method isCellPositionWithDrop_1($cellPosition is copy) {
        return $!jf_positionList.contains_1($cellPosition);
    }
    method anyCellPositionWithDrop_1($list is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if (self.isCellPositionWithDrop_1($list.get_1($index))) {
                return True;
            }
        }
        }
        return False;
    }
    method getLayerInterface_1($cellPosition is copy) {
        my $index = $!jf_positionList.indexOf_1($cellPosition);
        if (($index >= 0)) {
            return $!jf_layerList.get_1($index);
        } else {
            return JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        }
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory', org::allbinary::game::layer::waypoint::WaypointCellPositionHistory);

