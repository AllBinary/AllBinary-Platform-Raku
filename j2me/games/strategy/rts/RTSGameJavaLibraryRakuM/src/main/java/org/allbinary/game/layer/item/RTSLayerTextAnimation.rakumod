# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_RTSLayerTextAnimation;

class org::allbinary::game::layer::item::RTSLayerTextAnimation is org::allbinary::animation::Animation does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_image is rw = Any;
    has $.jf_text is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_RTSLayerTextAnimation or org::allbinary::game::layer::item::RTSLayerTextAnimation.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerTextAnimation;
        $jci_RTSLayerTextAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_RTSLayerTextAnimation() {
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_fontHeight = 0;
        self;
    }
    method jinit_RTSLayerTextAnimation_2($text is copy, $image is copy) {
        self.jinit_Animation_0();
        self.initFields_RTSLayerTextAnimation();
        $!jf_text = $text;
        $!jf_image = $image;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        self.org::allbinary::animation::Animation::paintXY_3($graphics, $x, $y);
        my $adjustedCostY = JR.i32($!jf_image.getHeight_0() - $!jf_fontHeight);
        $graphics.drawString_4($!jf_text, $x, JR.i32($y + $adjustedCostY), 0);
    }
}


JR.register('org::allbinary::game::layer::item::RTSLayerTextAnimation', org::allbinary::game::layer::item::RTSLayerTextAnimation);

