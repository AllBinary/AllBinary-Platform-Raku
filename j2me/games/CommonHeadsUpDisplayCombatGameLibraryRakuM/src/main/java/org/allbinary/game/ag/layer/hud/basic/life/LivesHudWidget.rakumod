# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.life
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_LivesHudWidget;

class org::allbinary::game::ag::layer::hud::basic::life::LivesHudWidget is org::allbinary::game::graphics::hud::BasicHud does org::allbinary::graphics::paint::PaintableInterface {
    has $.jf_lifeInterface is rw = Any;
    has $.jf_xArray is rw = Any;
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_LivesHudWidget or org::allbinary::game::ag::layer::hud::basic::life::LivesHudWidget.jclinit; }

    method jclinit() {
        return if $jci_LivesHudWidget;
        $jci_LivesHudWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_LivesHudWidget() {
        self;
    }
    method jinit_LivesHudWidget_4($animationInterface is copy, $lifeInterface is copy, $location is copy, $direction is copy) {
        self.jinit_BasicHud_4($location, $direction, 2, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        self.initFields_LivesHudWidget();
        $!jf_lifeInterface = $lifeInterface;
        my $size = self.getLifeInterface_0().getMaxlives_0();
        $!jf_xArray = JR.newArray($size, 0);
        $!jf_animationInterface = $animationInterface;
        self.jf_updateMaxWidth = JR.i32($!jf_lifeInterface.getMaxlives_0() * 16);
        self.jf_updateMaxHeight = 16;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::updateMeasurement_1($graphics);
        my $maxLives = self.getLifeInterface_0().getMaxlives_0();
        {
            my $index = 0;
            loop (; ($index < $maxLives); JR.inc('INT', $index, 1)) {
            $!jf_xArray[$index] = JR.i32(self.getX_0() + (JR.i32($index * 16)));
        }
        }
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::onDisplayChangeEvent_1($displayChangeEvent);
        self.jf_myFontProcessor = self.jf_updateMyFontProcessor;
    }
    method setX_1($x is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::setX_1($x);
        self.jf_myFontProcessor = self.jf_updateMyFontProcessor;
    }
    method paint_1($graphics is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        {
            my $index = self.getLifeInterface_0().get_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterface.paintXY_3($graphics, $!jf_xArray[$index], self.getY_0());
        }
        }
    }
    method paintThreed_1($graphics is copy) {
    }
    method getLifeInterface_0() {
        return $!jf_lifeInterface;
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::life::LivesHudWidget', org::allbinary::game::ag::layer::hud::basic::life::LivesHudWidget);

