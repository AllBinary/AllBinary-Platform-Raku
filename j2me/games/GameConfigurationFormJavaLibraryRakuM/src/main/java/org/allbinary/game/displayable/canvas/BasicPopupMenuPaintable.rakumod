# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_BasicPopupMenuPaintable;
my $jsf_BasicPopupMenuPaintable__NAME = 'MENU';

class org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_drawStringUtil is rw = Any;
    has $.jf_label is rw = Any;
    has $.jf_foregroundBasicColor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_rectangle is rw = Any;
    has $.jf_BORDER is rw = 0;
    has $.jf_heightOffset is rw = 0;
    has $.jf_offset is rw = 0;
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_BasicPopupMenuPaintable or org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable.jclinit; }

    method jclinit() {
        return if $jci_BasicPopupMenuPaintable;
        $jci_BasicPopupMenuPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }
    method jsget_NAME() is rw { $jci_BasicPopupMenuPaintable or org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable.jclinit; $jsf_BasicPopupMenuPaintable__NAME }

    method initFields_BasicPopupMenuPaintable() {
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_drawStringUtil = JR.c('org::allbinary::graphics::draw::DrawVerticalStringUtil').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        self;
    }
    method jinit_BasicPopupMenuPaintable_3($rectangle is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_Paintable_0();
        self.initFields_BasicPopupMenuPaintable();
        $!jf_foregroundBasicColor = $foregroundBasicColor;
        $!jf_label = $jsf_BasicPopupMenuPaintable__NAME;
        $!jf_rectangle = $rectangle;
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            $!jf_animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        } else {
            $!jf_animationInterface = JR.c('org::allbinary::animation::vector::RectangleFilledAnimation').new.jinit_RectangleFilledAnimation_3($!jf_rectangle.getWidth_0(), $!jf_rectangle.getHeight_0(), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_TRANSPARENT_GREY);
        }
        self.init_1($rectangle);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $isOpenGL = $features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL);
        $!jf_drawStringUtil.updateMeasurement_2($graphics, $!jf_label);
        my $BORDER = 0;
        if ((JR.c('org::allbinary::J2MEUtil').isHTML_0() || $isOpenGL)) {
            $BORDER = JR.idiv(JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font), 2);
        } elsif (((JR.c('org::allbinary::AndroidUtil').isAndroid_0() || JR.c('org::allbinary::J2MEUtil').isJ2SE_0()) || JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT)) {
            $BORDER = JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font);
        } else {
            $BORDER = JR.i32(JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font) * 2);
        }
        $!jf_BORDER = $BORDER;
        $!jf_heightOffset = JR.i32($!jf_rectangle.getHeight_0() - (JR.i32($font.getHeight_0() * $jsf_BasicPopupMenuPaintable__NAME.length_0())));
        if (JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0()) {
            $!jf_heightOffset = JR.i32($!jf_heightOffset - JR.i32($font.getHeight_0() + 2));
            if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
                $!jf_heightOffset = $font.getHeight_0();
            } else {
                $!jf_heightOffset = JR.i32($!jf_heightOffset - JR.i32($font.getHeight_0() + 2));
            }
        }
        $!jf_offset = JR.i32((JR.shr($!jf_heightOffset, 1)) + ((JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').getInstance_0().isJOGL_0() ?? 4 !! 0)));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method init_1($rectangle is copy) {
        $!jf_rectangle = $rectangle;
        my $width = $!jf_rectangle.getWidth_0();
        my $height = $!jf_rectangle.getHeight_0();
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
        } else {
            my $rectangleFilledAnimation = $!jf_animationInterface;
            $rectangleFilledAnimation.setWidth_1($width);
            $rectangleFilledAnimation.setHeight_1($height);
        }
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $point = $!jf_rectangle.getPoint_0();
        my $x = $point.getX_0();
        my $y = $point.getY_0();
        my $width = $!jf_rectangle.getWidth_0();
        my $height = $!jf_rectangle.getHeight_0();
        $!jf_animationInterface.paintXY_3($graphics, $x, $y);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, $!jf_foregroundBasicColor);
        $!jf_drawStringUtil.paintVerticle_5($graphics, $!jf_label, JR.i32($x + $!jf_BORDER), JR.i32($y + $!jf_offset), 0);
        $graphics.drawRect_4($x, $y, $width, $height);
    }
}


JR.register('org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable', org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable);

