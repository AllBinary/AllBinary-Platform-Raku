# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.level
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_LevelHudWidget;

class org::allbinary::game::ag::layer::hud::basic::level::LevelHudWidget is org::allbinary::game::graphics::hud::BasicHud does org::allbinary::graphics::paint::PaintableInterface {
    has $.jf_level is rw = 0;
    has $.jf_maxlevel is rw = 0;
    has $.jf_levelString is rw = Any;
    has $.jf_levelNumberCharArray is rw = Any;
    has $.jf_levelNumberTotalDigits is rw = 0;
    has $.jf_offset is rw = 0;
    has $.jf_primitiveLongUtil is rw = Any;

    submethod TWEAK() { $jci_LevelHudWidget or org::allbinary::game::ag::layer::hud::basic::level::LevelHudWidget.jclinit; }

    method jclinit() {
        return if $jci_LevelHudWidget;
        $jci_LevelHudWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_LevelHudWidget() {
        $!jf_levelNumberCharArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_CHAR_ARRAY;
        self;
    }
    method createHud_3($maxlevel is copy, $location is copy, $direction is copy) {
        $jci_LevelHudWidget or org::allbinary::game::ag::layer::hud::basic::level::LevelHudWidget.jclinit;
        return JR.c('org::allbinary::game::ag::layer::hud::basic::level::LevelHudWidget').new.jinit_LevelHudWidget_3($maxlevel, $location, $direction);
    }
    method jinit_LevelHudWidget_3($maxlevel is copy, $location is copy, $direction is copy) {
        self.jinit_BasicHud_4($location, $direction, 2, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREY);
        self.initFields_LevelHudWidget();
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(1000);
        my $LEVEL = 'Lv ';
        $!jf_levelString = $LEVEL.toCharArray_0();
        $!jf_maxlevel = $maxlevel;
        $!jf_level = $maxlevel;
        self.update_0();
        self.jf_updateMaxHeight = 14;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        self.jf_updateMaxWidth = JR.i32($font.getSize_0() * 4);
        $!jf_offset = JR.i32($font.charsWidth_3($!jf_levelString, 0, $!jf_levelString.elems) + $font.getSize_0());
        self.org::allbinary::game::graphics::hud::BasicHud::updateMeasurement_1($graphics);
    }
    method update_0() {
        $!jf_levelNumberCharArray = $!jf_primitiveLongUtil.getCharArray_1($!jf_level);
        $!jf_levelNumberTotalDigits = $!jf_primitiveLongUtil.getCurrentTotalDigits_0();
    }
    method setLevel_1($level is copy) {
        $!jf_level = $level;
        self.update_0();
    }
    method nextLevel_0() {
        JR.inc('INT', $!jf_level, 1);
        self.update_0();
    }
    method previousLevel_0() {
        JR.inc('INT', $!jf_level, -1);
        if (($!jf_level < 0)) {
            $!jf_level = 0;
        }
        self.update_0();
    }
    method isComplete_0() {
        if (($!jf_level <= $!jf_maxlevel)) {
            return False;
        } else {
            return True;
        }
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::paintDX_8($graphics, $!jf_levelString, 0, $!jf_levelString.elems, $!jf_levelNumberCharArray, 0, $!jf_levelNumberTotalDigits, $!jf_offset);
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::level::LevelHudWidget', org::allbinary::game::ag::layer::hud::basic::level::LevelHudWidget);

