# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_ScrollMapPlayerGameInput;

class org::allbinary::game::input::ScrollMapPlayerGameInput is org::allbinary::game::input::PlayerGameInput {
    has $.jf_inputProcessorArray is rw = Any;
    has $.jf_border is rw = 0;
    has $.jf_inputList is rw = Any;
    has $.jf_isSingleKeyProcessing is rw = False;
    has $.jf_geographicMapInterface is rw = Any;
    has $.jf_maxBottom is rw = 0;
    has $.jf_maxRight is rw = 0;
    has $.jf_scrollMapEvent is rw = Any;

    submethod TWEAK() { $jci_ScrollMapPlayerGameInput or org::allbinary::game::input::ScrollMapPlayerGameInput.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapPlayerGameInput;
        $jci_ScrollMapPlayerGameInput = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
    }

    method initFields_ScrollMapPlayerGameInput() {
        $!jf_inputProcessorArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_border = 150;
        $!jf_isSingleKeyProcessing = (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_REPEAT_PRESS) || JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_PRESS));
        $!jf_scrollMapEvent = JR.c('org::allbinary::layer::event::ScrollMapEvent').new.jinit_ScrollMapEvent_1(self);
        self;
    }
    method jinit_ScrollMapPlayerGameInput_3($geographicMapInterface is copy, $list is copy, $playerInputId is copy) {
        self.jinit_PlayerGameInput_3($list, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), $playerInputId);
        self.initFields_ScrollMapPlayerGameInput();
        self.initInputProcessors_0();
        $!jf_geographicMapInterface = $geographicMapInterface;
        $!jf_inputList = $list;
        self.init_0();
        self;
    }
    method move_2($dx is copy, $dy is copy) {
        my $terrainTiledLayer = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        $terrainTiledLayer.moveDXY_2(JR.i32(-$dx), JR.i32(-$dy));
        $!jf_scrollMapEvent.setDxDy_2(JR.i32(-$dx), JR.i32(-$dy));
        JR.c('org::allbinary::layer::event::ScrollMapEventHandler').getInstance_0().fireEvent_1($!jf_scrollMapEvent);
    }
    method init_0() {
        $!jf_maxBottom = self.getSpecialHeight_0();
        $!jf_maxRight = self.getSpecialWidth_0();
    }
    method scrollMiddleX_0() {
        my $terrainTiledLayer = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        self.move_2(JR.i32(-$terrainTiledLayer.getXP_0()), 0);
        if (($terrainTiledLayer.getWidth_0() < $displayInfo.getLastWidth_0())) {
            my $diffX = (JR.shr((JR.i32($displayInfo.getLastWidth_0() - $terrainTiledLayer.getWidth_0())), 1));
            self.move_2(JR.i32(-$diffX), 0);
        } else {
            my $diffX = (JR.shr((JR.i32($terrainTiledLayer.getWidth_0() - $displayInfo.getLastWidth_0())), 1));
            self.move_2($diffX, 0);
        }
    }
    method scrollY_1($anchor is copy) {
        my $terrainTiledLayer = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (($anchor == JR.c('javax::microedition::lcdui::Graphics').jsget_TOP)) {
            self.jf_logUtil.putF_3('Top', self, 'scrollY');
        } elsif (($anchor == JR.c('javax::microedition::lcdui::Graphics').jsget_BOTTOM)) {
            self.jf_logUtil.putF_3('Bottom', self, 'scrollY');
            my $diffY = (JR.i32($terrainTiledLayer.getHeight_0() - $displayInfo.getLastHeight_0()));
            self.move_2(0, $diffY);
        } elsif (($anchor == JR.c('javax::microedition::lcdui::Graphics').jsget_VCENTER)) {
            self.jf_logUtil.putF_3('Center', self, 'scrollY');
            my $diffY = JR.idiv((JR.i32($terrainTiledLayer.getHeight_0() - $displayInfo.getLastHeight_0())), 2);
            self.move_2(0, $diffY);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such Anchor Supported'));
        }
    }
    method up_0() {
        my $y = JR.i32($!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() - 10);
        if (self.keepOnMapMinY_1($y)) {
            self.move_2(0, JR.i32(-10));
        }
    }
    method down_0() {
        my $y = JR.i32(JR.i32(-$!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) + 10);
        if (self.keepOnMapMaxY_1($y)) {
            self.move_2(0, 10);
        }
    }
    method right_0() {
        my $x = JR.i32($!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() + 10);
        if (self.keepOnMapMinX_1($x)) {
            self.move_2(10, 0);
        }
    }
    method left_0() {
        my $x = JR.i32(JR.i32(-$!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) - 10);
        if (self.keepOnMapMaxX_1($x)) {
            self.move_2(JR.i32(-10), 0);
        }
    }
    method initInputProcessors_0() {
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP] = JR.c('org::allbinary::game::input::ScrollMapUpGameInputProcessor').new.jinit_ScrollMapUpGameInputProcessor_1(self);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN] = JR.c('org::allbinary::game::input::ScrollMapDownGameInputProcessor').new.jinit_ScrollMapDownGameInputProcessor_1(self);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9] = JR.c('org::allbinary::game::input::ScrollMapRightGameInputProcessor').new.jinit_ScrollMapRightGameInputProcessor_1(self);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7] = JR.c('org::allbinary::game::input::ScrollMapLeftGameInputProcessor').new.jinit_ScrollMapLeftGameInputProcessor_1(self);
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_inputProcessorArray);
    }
    method processInputKey_1($key is copy) {
        $!jf_inputProcessorArray[$key].processEvent_2(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0(), JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE);
    }
    method processInput_1($layerManager is copy) {
        {
            my $size = $!jf_inputList.size_0();
            my $key = 0;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $gameKeyEvent = $!jf_inputList.get_1($index);
                $key = $gameKeyEvent.getKey_0();
                self.processInputKey_1($key);
            }
            }
            if ($!jf_isSingleKeyProcessing) {
                self.clear_0();
            } else {
                self.update_0();
            }
            CATCH { default {
                my $jcaughtN81863 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81863, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81863;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_PROCESS_INPUT, $e);
                } else {
                    JR.throw($jcaughtN81863);
                }
            } }
        }
    }
    method getSpecialHeight_0() {
        my $terrainTiledLayer = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (($terrainTiledLayer.getHeight_0() > $displayInfo.getLastHeight_0())) {
            return JR.i32($terrainTiledLayer.getHeight_0() - $displayInfo.getLastHeight_0());
        } else {
            return JR.i32(JR.i32($displayInfo.getLastHeight_0() - $terrainTiledLayer.getHeight_0()) + $terrainTiledLayer.getCellHeight_0());
        }
    }
    method getSpecialWidth_0() {
        my $terrainTiledLayer = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (($terrainTiledLayer.getWidth_0() > $displayInfo.getLastWidth_0())) {
            return JR.i32($terrainTiledLayer.getWidth_0() - $displayInfo.getLastWidth_0());
        } else {
            return JR.i32(JR.i32($displayInfo.getLastWidth_0() - $terrainTiledLayer.getWidth_0()) + $terrainTiledLayer.getCellWidth_0());
        }
    }
    method keepOnMapMaxY_1($newY is copy) {
        my $y = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0();
        if (($y > JR.i32($!jf_maxBottom + $!jf_border))) {
            return False;
        } else {
            return True;
        }
    }
    method keepOnMapMinY_1($newY is copy) {
        my $y = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0();
        if (($y < JR.i32(-$!jf_border))) {
            return False;
        } else {
            return True;
        }
    }
    method keepOnMapMaxX_1($newX is copy) {
        my $x = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0();
        if (($x < JR.i32(JR.i32(-$!jf_maxRight) - $!jf_border))) {
            return False;
        } else {
            return True;
        }
    }
    method keepOnMapMinX_1($newX is copy) {
        my $x = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0();
        if (($x > $!jf_border)) {
            return False;
        } else {
            return True;
        }
    }
}


JR.register('org::allbinary::game::input::ScrollMapPlayerGameInput', org::allbinary::game::input::ScrollMapPlayerGameInput);

