# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABCustomImageItem;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_TechnologyRTSInterfaceImageItem;

class org::allbinary::game::layer::TechnologyRTSInterfaceImageItem is org::allbinary::graphics::form::item::ABCustomImageItem does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_rtsInterface is rw = Any;
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_LEVEL is rw = Any;
    has $.jf_COST is rw = Any;
    has $.jf_DOLLAR is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_costString is rw = Any;
    has $.jf_costLength is rw = 0;
    has $.jf_levelString is rw = Any;
    has $.jf_levelLength is rw = 0;
    has $.jf_adjustedCostLabelY is rw = 0;
    has $.jf_adjustedCostX is rw = 0;
    has $.jf_adjustedCostY is rw = 0;
    has $.jf_adjustedLevelX is rw = 0;
    has $.jf_adjustedLevelY is rw = 0;

    submethod TWEAK() { $jci_TechnologyRTSInterfaceImageItem or org::allbinary::game::layer::TechnologyRTSInterfaceImageItem.jclinit; }

    method jclinit() {
        return if $jci_TechnologyRTSInterfaceImageItem;
        $jci_TechnologyRTSInterfaceImageItem = True;
        org::allbinary::graphics::form::item::ABCustomImageItem.jclinit;
    }

    method initFields_TechnologyRTSInterfaceImageItem() {
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(10000);
        $!jf_LEVEL = 'Level';
        $!jf_COST = 'Cost';
        $!jf_DOLLAR = '$';
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_costString = JR.c('org::allbinary::logic::java::character::CharArrayFactory').getInstance_0().getZeroCharArray_0();
        $!jf_levelString = JR.c('org::allbinary::logic::java::character::CharArrayFactory').getInstance_0().getZeroCharArray_0();
        self;
    }
    method jinit_TechnologyRTSInterfaceImageItem_6($label is copy, $img is copy, $layout is copy, $altText is copy, $basicColor is copy, $rtsInterface is copy) {
        self.jinit_ABCustomImageItem_6($label, $img, $layout, $altText, $basicColor, 0);
        self.initFields_TechnologyRTSInterfaceImageItem();
        $!jf_rtsInterface = $rtsInterface;
        self.update_0();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        my $fontHeight = $font.getHeight_0();
        my $imageHeight = 0;
        my $image = self.getImage_0();
        if ((!JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
            $imageHeight = $image.getHeight_0();
        }
        $!jf_adjustedCostLabelY = JR.arith('MINUS', JR.arith('PLUS', (-self.jf_yOffset), $imageHeight), (JR.i32(3 * $fontHeight)));
        $!jf_adjustedCostY = JR.arith('MINUS', JR.arith('PLUS', (-self.jf_yOffset), $imageHeight), (JR.i32(2 * $fontHeight)));
        $!jf_adjustedCostX = JR.i32(2 + (JR.i32($!jf_DOLLAR.length_0() * (JR.i32($fontHeight - 1)))));
        $!jf_adjustedLevelY = JR.arith('MINUS', JR.arith('PLUS', (-self.jf_yOffset), $imageHeight), $fontHeight);
        $!jf_adjustedLevelX = JR.i32(2 + (JR.i32($!jf_LEVEL.length_0() * (JR.i32($fontHeight - 1)))));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method getRtsInterface_0() {
        return $!jf_rtsInterface;
    }
    method update_0() {
        $!jf_costString = $!jf_primitiveLongUtil.getCharArray_1(self.getRtsInterface_0().getUpgradeCost_0());
        $!jf_levelString = $!jf_primitiveLongUtil.getCharArray_1(self.getRtsInterface_0().getLevel_0());
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        self.org::allbinary::graphics::form::item::ABCustomImageItem::paintXY_3($graphics, $x, $y);
        my $xa = JR.i32($x + 2);
        $graphics.drawString_4($!jf_COST, $xa, JR.i32($y + $!jf_adjustedCostLabelY), 0);
        $graphics.drawString_4($!jf_DOLLAR, $xa, JR.i32($y + $!jf_adjustedCostY), 0);
        $graphics.drawChars_6($!jf_costString, 0, $!jf_costLength, JR.i32($x + $!jf_adjustedCostX), JR.i32($y + $!jf_adjustedCostY), 0);
        $graphics.drawString_4($!jf_LEVEL, $xa, JR.i32($y + $!jf_adjustedLevelY), 0);
        $graphics.drawChars_6($!jf_levelString, 0, $!jf_levelLength, JR.i32($x + $!jf_adjustedLevelX), JR.i32($y + $!jf_adjustedLevelY), 0);
    }
}


JR.register('org::allbinary::game::layer::TechnologyRTSInterfaceImageItem', org::allbinary::game::layer::TechnologyRTSInterfaceImageItem);

