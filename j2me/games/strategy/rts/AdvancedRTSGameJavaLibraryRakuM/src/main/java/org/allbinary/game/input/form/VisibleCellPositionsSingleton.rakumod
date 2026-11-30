# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::building::event::BuildingEventListenerInterface;
need org::allbinary::layer::event::ScrollMapEventListenerInterface;
my $jci_VisibleCellPositionsSingleton;
my $jsf_VisibleCellPositionsSingleton__instance = Any;

class org::allbinary::game::input::form::VisibleCellPositionsSingleton is java::lang::Object does org::allbinary::game::layer::building::event::BuildingEventListenerInterface does org::allbinary::layer::event::ScrollMapEventListenerInterface {
    has $.jf_stationaryVisibleCellPositions is rw = Any;
    has $.jf_visibleCellPositions is rw = Any;
    has $.jf_currentlyVisibleCellPositions is rw = Any;
    has $.jf_ALL_VISIBLE_TILEDLAYER is rw = Any;
    has $.jf_simpleTiledLayer is rw = Any;
    has $.jf_paintSimpleTiledLayer is rw = Any;
    has $.jf_currentIndex is rw = 0;

    submethod TWEAK() { $jci_VisibleCellPositionsSingleton or org::allbinary::game::input::form::VisibleCellPositionsSingleton.jclinit; }

    method jclinit() {
        return if $jci_VisibleCellPositionsSingleton;
        $jci_VisibleCellPositionsSingleton = True;
        $jsf_VisibleCellPositionsSingleton__instance = JR.c('org::allbinary::game::input::form::VisibleCellPositionsSingleton').new.jinit_VisibleCellPositionsSingleton_0();
    }
    method jsget_instance() is rw { $jci_VisibleCellPositionsSingleton or org::allbinary::game::input::form::VisibleCellPositionsSingleton.jclinit; $jsf_VisibleCellPositionsSingleton__instance }

    method initFields_VisibleCellPositionsSingleton() {
        $!jf_stationaryVisibleCellPositions = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_SHORT_ARRAY_ARRAY;
        $!jf_visibleCellPositions = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_SHORT_ARRAY_ARRAY;
        $!jf_currentlyVisibleCellPositions = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_SHORT_ARRAY_ARRAY;
        $!jf_ALL_VISIBLE_TILEDLAYER = JR.c('javax::microedition::lcdui::game::SimpleTiledLayer').new.jinit_SimpleTiledLayer_4(0, 0, 0, 0);
        $!jf_simpleTiledLayer = $!jf_ALL_VISIBLE_TILEDLAYER;
        $!jf_paintSimpleTiledLayer = $!jf_ALL_VISIBLE_TILEDLAYER;
        self;
    }
    method getInstance_0() {
        $jci_VisibleCellPositionsSingleton or org::allbinary::game::input::form::VisibleCellPositionsSingleton.jclinit;
        return $jsf_VisibleCellPositionsSingleton__instance;
    }
    method jinit_VisibleCellPositionsSingleton_0() {
        self.jinit_Object_0();
        self.initFields_VisibleCellPositionsSingleton();
        JR.c('org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler').getInstance_0().addListenerInterface_1(self);
        JR.c('org::allbinary::layer::event::ScrollMapEventHandler').getInstance_0().addListenerInterface_1(self);
        self;
    }
    method init_1($simpleTiledLayer is copy) {
        $!jf_paintSimpleTiledLayer = $!jf_ALL_VISIBLE_TILEDLAYER;
        $!jf_currentIndex = 0;
        my $rows = $simpleTiledLayer.getRows_0();
        my $columns = $simpleTiledLayer.getColumns_0();
        $!jf_stationaryVisibleCellPositions = JR.newArray2($rows, $columns, 0);
        $!jf_visibleCellPositions = JR.newArray2($rows, $columns, 0);
        $!jf_currentlyVisibleCellPositions = JR.newArray2($rows, $columns, 0);
        self.setSimpleTiledLayer_1($simpleTiledLayer);
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onBuildingEvent_1($event is copy) {
        $!jf_paintSimpleTiledLayer = $!jf_simpleTiledLayer;
    }
    method onMoveEvent_1($scrollMapEvent is copy) {
        self.move_2($scrollMapEvent.getDx_0(), $scrollMapEvent.getDy_0());
    }
    method addStationaryCellPositions_1($list is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $cellPosition = $list.get_1($index);
            $!jf_stationaryVisibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]++;
        }
        }
    }
    method removeStationaryCellPositions_1($list is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $cellPosition = $list.get_1($index);
            $!jf_stationaryVisibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]--;
        }
        }
    }
    method update_0() {
        if (($!jf_currentIndex == 0)) {
            my $temp = $!jf_currentlyVisibleCellPositions;
            $!jf_currentlyVisibleCellPositions = $!jf_visibleCellPositions;
            $!jf_visibleCellPositions = $temp;
            {
                my $index = JR.i32($!jf_visibleCellPositions.elems - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                {
                    my $index2 = JR.i32($!jf_visibleCellPositions[0].elems - 1);
                    loop (; ($index2 >= 0); JR.inc('INT', $index2, -1)) {
                    $!jf_visibleCellPositions[$index][$index2] = $!jf_stationaryVisibleCellPositions[$index][$index2];
                }
                }
            }
            }
        }
        JR.inc('INT', $!jf_currentIndex, 1);
        if (($!jf_currentIndex > 10)) {
            $!jf_currentIndex = 0;
        }
    }
    method shouldProcess_0() {
        if (($!jf_currentIndex == 0)) {
            return True;
        } else {
            return False;
        }
    }
    method addCellPositions_1($list is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $cellPosition = $list.get_1($index);
            $!jf_visibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]++;
        }
        }
    }
    method isVisible_1($cellPosition is copy) {
        if (($!jf_visibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()] > 0)) {
            return True;
        } else {
            return False;
        }
    }
    method move_2($dx is copy, $dy is copy) {
        self.getSimpleTiledLayer_0().moveDXY_2($dx, $dy);
    }
    method paint_1($graphics is copy) {
        $!jf_paintSimpleTiledLayer.paint_2($graphics, $!jf_currentlyVisibleCellPositions);
    }
    method setSimpleTiledLayer_1($simpleTiledLayer is copy) {
        $!jf_simpleTiledLayer = $simpleTiledLayer;
    }
    method getSimpleTiledLayer_0() {
        return $!jf_simpleTiledLayer;
    }
}


JR.register('org::allbinary::game::input::form::VisibleCellPositionsSingleton', org::allbinary::game::input::form::VisibleCellPositionsSingleton);

