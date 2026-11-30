# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AllBinaryGameLayer;
need org::allbinary::game::input::PlayerGameInputCompositeInterface;
my $jci_PlayerGameInputGameLayer;

class org::allbinary::game::layer::PlayerGameInputGameLayer is org::allbinary::game::layer::AllBinaryGameLayer does org::allbinary::game::input::PlayerGameInputCompositeInterface {
    has $.jf_playerGameInput is rw = Any;

    submethod TWEAK() { $jci_PlayerGameInputGameLayer or org::allbinary::game::layer::PlayerGameInputGameLayer.jclinit; }

    method jclinit() {
        return if $jci_PlayerGameInputGameLayer;
        $jci_PlayerGameInputGameLayer = True;
        org::allbinary::game::layer::AllBinaryGameLayer.jclinit;
    }

    method initFields_PlayerGameInputGameLayer() {
        self;
    }
    method jinit_PlayerGameInputGameLayer_1($playerInputId is copy) {
        self.jinit_AllBinaryGameLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 0, 0), JR.c('org::allbinary::view::StaticViewPosition').new.jinit_StaticViewPosition_3(0, 0, 0));
        self.initFields_PlayerGameInputGameLayer();
        $!jf_playerGameInput = JR.c('org::allbinary::game::input::PlayerGameInput').new.jinit_PlayerGameInput_3(self.getGameKeyEventList_0(), JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), $playerInputId);
        my $canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        self.jf_logUtil.putF_3('Danger Danger Danger: Should Not Be Called Except For Testing Input', self, $canvasStrings.jf_PAINT);
        self;
    }
    method getPlayerGameInput_0() {
        return $!jf_playerGameInput;
    }
    method initInputProcessors_0() {
    }
    method processInput_1($myManager is copy) {
    }
    method paint_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::layer::PlayerGameInputGameLayer', org::allbinary::game::layer::PlayerGameInputGameLayer);

