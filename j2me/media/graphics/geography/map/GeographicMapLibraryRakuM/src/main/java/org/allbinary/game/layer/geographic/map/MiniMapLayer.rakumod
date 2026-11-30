# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayer;
need org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface;
my $jci_MiniMapLayer;

class org::allbinary::game::layer::geographic::map::MiniMapLayer is org::allbinary::layer::AllBinaryLayer does org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface {
    has $.jf_allBinaryTiledLayer is rw = Any;
    has $.jf_geographicMapCellPositionFactory is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_basicColorList is rw = Any;
    has $.jf_positionList is rw = Any;
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_MiniMapLayer or org::allbinary::game::layer::geographic::map::MiniMapLayer.jclinit; }

    method jclinit() {
        return if $jci_MiniMapLayer;
        $jci_MiniMapLayer = True;
        org::allbinary::layer::AllBinaryLayer.jclinit;
    }

    method initFields_MiniMapLayer() {
        self;
    }
    method jinit_MiniMapLayer_2($geographicMapInterface is copy, $viewPosition is copy) {
        self.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(0, $viewPosition.getY_0()), $geographicMapInterface.getAllBinaryTiledLayer_0().getWidth_0(), $geographicMapInterface.getAllBinaryTiledLayer_0().getHeight_0()), $viewPosition);
        self.initFields_MiniMapLayer();
        $!jf_allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        $!jf_geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        $!jf_animationInterface = JR.c('org::allbinary::animation::vector::CircleFilledAnimation').new.jinit_CircleFilledAnimation_3($!jf_allBinaryTiledLayer.getCellWidth_0(), $!jf_allBinaryTiledLayer.getCellHeight_0(), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_basicColorList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_positionList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        JR.c('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler').getInstance_0().addListener_1(self);
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_allBinaryTiledLayer.setPosition_3(self.jf_x, self.jf_y, self.jf_z);
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onRemoveGeographicMapCellPositionEvent_1($geographicMapCellPositionEvent is copy) {
        my $colorCompositeInterface = $geographicMapCellPositionEvent.getSource_0();
        my $index = $!jf_list.indexOf_1($colorCompositeInterface);
        if (($index >= 0)) {
            $!jf_list.removeAt_1($index);
            $!jf_basicColorList.removeAt_1($index);
            $!jf_positionList.removeAt_1($index);
        }
    }
    method onGeographicMapCellPositionEvent_1($geographicMapCellPositionEvent is copy) {
        my $colorCompositeInterface = $geographicMapCellPositionEvent.getSource_0();
        my $layerIndex = JR.i32(-1);
        my $size = $!jf_list.size_0();
        my $nextColorCompositeInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextColorCompositeInterface = $!jf_list.get_1($index);
            if ((JR.same($nextColorCompositeInterface, $colorCompositeInterface))) {
                $layerIndex = $index;
                last;
            }
        }
        }
        my $geographicMapCellPosition = $!jf_geographicMapCellPositionFactory.getInstance_1($geographicMapCellPositionEvent.getGeographicMapCellPosition_0());
        my $point = $geographicMapCellPosition.getPoint_0();
        if (($layerIndex == JR.i32(-1))) {
            $!jf_list.add_1($colorCompositeInterface);
            my $basicColor = $colorCompositeInterface.getBasicColorP_0();
            $!jf_basicColorList.add_1($basicColor);
            $!jf_positionList.add_1($point);
            $layerIndex = JR.i32($!jf_basicColorList.size_0() - 1);
        } else {
            $!jf_positionList.set_2($layerIndex, $point);
        }
    }
    method paintDots_1($graphics is copy) {
        my $localPositionList = $!jf_positionList;
        my $localBasicColorList = $!jf_basicColorList;
        my $length = $localPositionList.size_0();
        my $point = Any;
        my $basicColor = Any;
        {
            my $index = $length;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $point = $localPositionList.get_1($index);
            $basicColor = $localBasicColorList.get_1($index);
            $graphics.setColor_1($basicColor.intValue_0());
            $!jf_animationInterface.setBasicColorP_1($basicColor);
            $!jf_animationInterface.paintXY_3($graphics, JR.arith('PLUS', $point.getX_0(), self.jf_x), JR.arith('PLUS', $point.getY_0(), self.jf_y));
        }
        }
    }
    method paint_1($graphics is copy) {
        $!jf_allBinaryTiledLayer.paint_1($graphics);
        self.paintDots_1($graphics);
    }
}


JR.register('org::allbinary::game::layer::geographic::map::MiniMapLayer', org::allbinary::game::layer::geographic::map::MiniMapLayer);

