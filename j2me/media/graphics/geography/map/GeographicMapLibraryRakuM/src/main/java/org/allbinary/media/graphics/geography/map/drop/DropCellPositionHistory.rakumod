# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
use v6.d;
need JR;
need java::lang::Object;
my $jci_DropCellPositionHistory;
my $jsf_DropCellPositionHistory__SINGLETON = Any;

class org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory is java::lang::Object {
    has $.jf_cellPositionFactory is rw = Any;
    has $.jf_positionList is rw = Any;
    has $.jf_layerList is rw = Any;

    submethod TWEAK() { $jci_DropCellPositionHistory or org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory.jclinit; }

    method jclinit() {
        return if $jci_DropCellPositionHistory;
        $jci_DropCellPositionHistory = True;
        $jsf_DropCellPositionHistory__SINGLETON = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').new.jinit_DropCellPositionHistory_0();
    }
    method jsget_SINGLETON() is rw { $jci_DropCellPositionHistory or org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory.jclinit; $jsf_DropCellPositionHistory__SINGLETON }

    method initFields_DropCellPositionHistory() {
        $!jf_cellPositionFactory = JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0();
        $!jf_positionList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_layerList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_DropCellPositionHistory_0() {
        self.jinit_Object_0();
        self.initFields_DropCellPositionHistory();
        self;
    }
    method getInstance_0() {
        $jci_DropCellPositionHistory or org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory.jclinit;
        return $jsf_DropCellPositionHistory__SINGLETON;
    }
    method add_2($cellPosition is copy, $layerInterface is copy) {
        $!jf_positionList.add_1($cellPosition);
        $!jf_layerList.add_1($layerInterface);
    }
    method addAll_2($list is copy, $layerInterface is copy) {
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
    method removeAll_1($layerInterface is copy) {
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
    method getCellPositionWithDrop_1($list is copy) {
        my $cellPosition = Any;
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $cellPosition = $list.get_1($index);
            if (self.isCellPositionWithDrop_1($cellPosition)) {
                return $cellPosition;
            }
        }
        }
        return $!jf_cellPositionFactory.jf_NONE;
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


JR.register('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory', org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory);

