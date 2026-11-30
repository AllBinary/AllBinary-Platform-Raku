# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_SelectionHudPaintable;

class org::allbinary::game::layer::SelectionHudPaintable is org::allbinary::graphics::paint::InitUpdatePaintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_y is rw = 0;
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_x is rw = 0;
    has $.jf_textX is rw = 0;
    has $.jf_imageX is rw = 0;
    has $.jf_basicColor is rw = Any;
    has $.jf_color is rw = 0;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;
    has $.jf_name is rw = Any;
    has $.jf_animationInterface is rw = Any;
    has $.jf_backgroundColor is rw = 0;

    submethod TWEAK() { $jci_SelectionHudPaintable or org::allbinary::game::layer::SelectionHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_SelectionHudPaintable;
        $jci_SelectionHudPaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_SelectionHudPaintable() {
        $!jf_y = JR.i32(JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0().jf_STANDARD_BUTTON_SIZE + 17);
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK;
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_backgroundColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREY.intValue_0();
        self;
    }
    method jinit_SelectionHudPaintable_0() {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_SelectionHudPaintable();
        self.update_0();
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(10000);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
        my $font = $graphics.getFont_0();
        self.setHeight_1(JR.arith('PLUS', $commonButtons.jf_STANDARD_BUTTON_SIZE, $font.getHeight_0()));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method update_0() {
        my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
        my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
        my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_x = JR.i32($commonButtons.jf_STANDARD_BUTTON_SIZE + $touchButtonLocationHelper.getColumnsRemainderHalf_0());
        $!jf_textX = JR.i32(self.getX_0() + 4);
        $!jf_width = JR.i32($displayInfoSingleton.getLastWidth_0() - JR.i32(self.getX_0() * 2));
        $!jf_imageX = JR.i32(JR.i32(self.getWidth_0() + $touchButtonLocationHelper.getColumnsRemainderHalf_0()) - 10);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method updateSelectionInfo_0() {
    }
    method updateInfo_0() {
    }
    method getPrimitiveLongUtil_0() {
        return $!jf_primitiveLongUtil;
    }
    method setAnimationInterface_1($animationInterface is copy) {
        $!jf_animationInterface = $animationInterface;
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
        self.setColor_1($basicColor.intValue_0());
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method setColor_1($color is copy) {
        $!jf_color = $color;
    }
    method getColor_0() {
        return $!jf_color;
    }
    method getWidth_0() {
        return $!jf_width;
    }
    method setHeight_1($height is copy) {
        $!jf_height = $height;
    }
    method getHeight_0() {
        return $!jf_height;
    }
    method getX_0() {
        return $!jf_x;
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $graphics.setColor_1($!jf_backgroundColor);
        $graphics.drawRect_4(self.getX_0(), $!jf_y, self.getWidth_0(), self.getHeight_0());
        $graphics.setColor_1(self.getColor_0());
        $graphics.drawString_4(self.getName_0(), $!jf_textX, $!jf_y, 0);
    }
}


JR.register('org::allbinary::game::layer::SelectionHudPaintable', org::allbinary::game::layer::SelectionHudPaintable);

