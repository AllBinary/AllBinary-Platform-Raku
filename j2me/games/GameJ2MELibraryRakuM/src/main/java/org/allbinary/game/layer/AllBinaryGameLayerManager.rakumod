# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayerManager;
my $jci_AllBinaryGameLayerManager;
my $jsf_AllBinaryGameLayerManager__NULL_ALLBINARY_LAYER_MANAGER = Any;
my $jsf_AllBinaryGameLayerManager__ID = Any;

class org::allbinary::game::layer::AllBinaryGameLayerManager is org::allbinary::layer::AllBinaryLayerManager {
    has $.jf_backgroundBasicColor is rw = Any;
    has $.jf_foregroundBasicColor is rw = Any;
    has $.jf_gameInfo is rw = Any;
    has $.jf_playerGameInputCompositeInterface is rw = Any;

    submethod TWEAK() { $jci_AllBinaryGameLayerManager or org::allbinary::game::layer::AllBinaryGameLayerManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryGameLayerManager;
        $jci_AllBinaryGameLayerManager = True;
        org::allbinary::layer::AllBinaryLayerManager.jclinit;
        $jsf_AllBinaryGameLayerManager__NULL_ALLBINARY_LAYER_MANAGER = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $jsf_AllBinaryGameLayerManager__ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(22);
    }
    method jsget_NULL_ALLBINARY_LAYER_MANAGER() is rw { $jci_AllBinaryGameLayerManager or org::allbinary::game::layer::AllBinaryGameLayerManager.jclinit; $jsf_AllBinaryGameLayerManager__NULL_ALLBINARY_LAYER_MANAGER }
    method jsget_ID() is rw { $jci_AllBinaryGameLayerManager or org::allbinary::game::layer::AllBinaryGameLayerManager.jclinit; $jsf_AllBinaryGameLayerManager__ID }

    method initFields_AllBinaryGameLayerManager() {
        $!jf_playerGameInputCompositeInterface = JR.c('org::allbinary::game::input::NullPlayerGameInputComposite').jsget_NULL_PLAYER_GAME_INPUT_COMPOSITE;
        self;
    }
    method getNullInstance_0() {
        $jci_AllBinaryGameLayerManager or org::allbinary::game::layer::AllBinaryGameLayerManager.jclinit;
        if ((JR.same($jsf_AllBinaryGameLayerManager__NULL_ALLBINARY_LAYER_MANAGER, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_AllBinaryGameLayerManager__NULL_ALLBINARY_LAYER_MANAGER = JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').new.jinit_AllBinaryGameLayerManager_3(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE, JR.c('org::allbinary::game::GameInfo').jsget_NONE);
        }
        return $jsf_AllBinaryGameLayerManager__NULL_ALLBINARY_LAYER_MANAGER;
    }
    method jinit_AllBinaryGameLayerManager_3($backgroundBasicColor is copy, $foregroundBasicColor is copy, $gameInfo is copy) {
        self.jinit_AllBinaryLayerManager_0();
        self.initFields_AllBinaryGameLayerManager();
        $!jf_backgroundBasicColor = $backgroundBasicColor;
        $!jf_foregroundBasicColor = $foregroundBasicColor;
        my $itemColorFactory = JR.c('org::allbinary::graphics::ItemColorFactory').getInstance_0();
        $itemColorFactory.jf_INVERT_PAINT = $!jf_backgroundBasicColor.intValue_0();
        $itemColorFactory.jf_PAINT = $!jf_foregroundBasicColor.intValue_0();
        $!jf_gameInfo = $gameInfo;
        self;
    }
    method getLayerManager_0() {
        return self;
    }
    method init_0() {
    }
    method getBackgroundBasicColor_0() {
        return $!jf_backgroundBasicColor;
    }
    method setBackgroundBasicColor_1($backgroundBasicColor is copy) {
        $!jf_backgroundBasicColor = $backgroundBasicColor;
        JR.c('org::allbinary::graphics::ItemColorFactory').getInstance_0().jf_INVERT_PAINT = $!jf_backgroundBasicColor.intValue_0();
    }
    method getForegroundBasicColor_0() {
        return $!jf_foregroundBasicColor;
    }
    method setForegroundBasicColor_1($foregroundBasicColor is copy) {
        $!jf_foregroundBasicColor = $foregroundBasicColor;
        JR.c('org::allbinary::graphics::ItemColorFactory').getInstance_0().jf_PAINT = $!jf_foregroundBasicColor.intValue_0();
    }
    method getGameInfo_0() {
        return $!jf_gameInfo;
    }
    method setGameInfo_1($gameInfo is copy) {
        $!jf_gameInfo = $gameInfo;
    }
    method setLayerProcessorList_1($list is copy) {
        my $layerProcessorInterfaceArray = JR.newArray($list.size_0(), Any);
        my $size = $layerProcessorInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $layerProcessorInterfaceArray[$index] = $list.jf_objectArray[$index];
        }
        }
        self.setLayerProcessorArray_1($layerProcessorInterfaceArray);
    }
    method setPlayerGameInputCompositeInterface_1($playerGameInputCompositeInterface is copy) {
        $!jf_playerGameInputCompositeInterface = $playerGameInputCompositeInterface;
    }
    method getPlayerGameInputCompositeInterface_0() {
        return $!jf_playerGameInputCompositeInterface;
    }
}


JR.register('org::allbinary::game::layer::AllBinaryGameLayerManager', org::allbinary::game::layer::AllBinaryGameLayerManager);

