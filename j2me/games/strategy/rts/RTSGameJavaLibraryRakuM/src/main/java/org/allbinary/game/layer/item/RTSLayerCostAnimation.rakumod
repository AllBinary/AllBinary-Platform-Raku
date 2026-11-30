# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::game::rts::technology::event::TechEventListenerInterface;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_RTSLayerCostAnimation;

class org::allbinary::game::layer::item::RTSLayerCostAnimation is org::allbinary::animation::Animation does org::allbinary::game::rts::technology::event::TechEventListenerInterface does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_DOLLAR is rw = Any;
    has $.jf_image is rw = Any;
    has $.jf_layerInterfaceFactoryInterface is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_costString is rw = Any;
    has $.jf_len is rw = 0;
    has $.jf_adjustedCostX is rw = 0;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_RTSLayerCostAnimation or org::allbinary::game::layer::item::RTSLayerCostAnimation.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerCostAnimation;
        $jci_RTSLayerCostAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_RTSLayerCostAnimation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(10000);
        $!jf_DOLLAR = '$';
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_costString = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_CHAR_ARRAY;
        $!jf_fontHeight = 0;
        self;
    }
    method jinit_RTSLayerCostAnimation_2($image is copy, $layerInterfaceFactoryInterface is copy) {
        self.jinit_Animation_0();
        self.initFields_RTSLayerCostAnimation();
        $!jf_image = $image;
        $!jf_layerInterfaceFactoryInterface = $layerInterfaceFactoryInterface;
        self.update_0();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_adjustedCostX = $font.stringWidth_1($!jf_DOLLAR);
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method onEvent_1($event is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onTechEvent_1($event is copy) {
        {
            self.update_0();
            CATCH { default {
                my $jcaughtN75015 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75015, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75015;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'onTechEvent', $e);
                } else {
                    JR.throw($jcaughtN75015);
                }
            } }
        }
    }
    method update_0() {
        $!jf_len = 0;
        $!jf_costString = $!jf_primitiveLongUtil.getCharArray_1($!jf_layerInterfaceFactoryInterface.getCost_0());
        $!jf_len = $!jf_primitiveLongUtil.getCurrentTotalDigits_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        self.org::allbinary::animation::Animation::paintXY_3($graphics, $x, $y);
        my $adjustedCostY = JR.i32($!jf_image.getHeight_0() - $!jf_fontHeight);
        my $xa = JR.i32($x + 2);
        $graphics.drawString_4($!jf_DOLLAR, $xa, JR.i32($y + $adjustedCostY), 0);
        $graphics.drawChars_6($!jf_costString, 0, $!jf_len, JR.i32($x + $!jf_adjustedCostX), JR.i32($y + $adjustedCostY), 0);
    }
}


JR.register('org::allbinary::game::layer::item::RTSLayerCostAnimation', org::allbinary::game::layer::item::RTSLayerCostAnimation);

