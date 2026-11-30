# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
need org::allbinary::graphics::paint::PaintableInterface;
need org::allbinary::game::health::HealthListenerInterface;
my $jci_HealthHudWidget;

class org::allbinary::game::ag::layer::hud::basic::health::HealthHudWidget is org::allbinary::game::graphics::hud::BasicHud does org::allbinary::graphics::paint::PaintableInterface does org::allbinary::game::health::HealthListenerInterface {
    has $.jf_healthScale is rw = 0;
    has $.jf_animationInterface is rw = Any;
    has $.jf_healthInterface is rw = Any;
    has $.jf_max is rw = 0;
    has $.jf_xArray is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_slowBeatTimeDelayHelper is rw = Any;
    has $.jf_mediumBeatTimeDelayHelper is rw = Any;
    has $.jf_fastBeatTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_HealthHudWidget or org::allbinary::game::ag::layer::hud::basic::health::HealthHudWidget.jclinit; }

    method jclinit() {
        return if $jci_HealthHudWidget;
        $jci_HealthHudWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_HealthHudWidget() {
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::NoTimeDelayHelper').jsget_SINGLETON;
        $!jf_slowBeatTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1280);
        $!jf_mediumBeatTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(640);
        $!jf_fastBeatTimeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(320);
        self;
    }
    method jinit_HealthHudWidget_4($animationInterface is copy, $healthInterface is copy, $location is copy, $direction is copy) {
        self.jinit_BasicHud_4($location, $direction, 2, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        self.initFields_HealthHudWidget();
        $!jf_animationInterface = $animationInterface;
        $!jf_healthInterface = $healthInterface;
        $!jf_healthInterface.addListener_1(self);
        $!jf_healthScale = JR.i32((JR.idiv($!jf_healthInterface.getMaxHealth_0(), 6)) + 1);
        self.onHealthChange_0();
        self.jf_updateMaxWidth = JR.i32($healthInterface.getMaxHealth_0() * 16);
        self.jf_updateMaxHeight = 16;
        $!jf_xArray = JR.newArray(30, 0);
        self.update_0();
        self;
    }
    method update_0() {
        if ((($!jf_xArray).defined)) {
            {
                my $index = 0;
                loop (; ($index < $!jf_xArray.elems); JR.inc('INT', $index, 1)) {
                $!jf_xArray[$index] = JR.i32(self.getX_0() + (JR.i32($index * 16)));
            }
            }
        }
    }
    method setX_1($x is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::setX_1($x);
        self.update_0();
    }
    method onHealthChange_0() {
        $!jf_max = (JR.idiv($!jf_healthInterface.getHealth_0(), $!jf_healthScale));
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::NoTimeDelayHelper').jsget_SINGLETON;
        if ((($!jf_max <= 1) && $!jf_healthInterface.isAlive_0())) {
            $!jf_max = 1;
            if ((JR.i32($!jf_healthScale - $!jf_healthInterface.getHealth_0()) > JR.idiv((JR.i32($!jf_healthScale * 2)), 3))) {
                $!jf_timeDelayHelper = $!jf_slowBeatTimeDelayHelper;
            } elsif ((JR.i32($!jf_healthScale - $!jf_healthInterface.getHealth_0()) > JR.idiv($!jf_healthScale, 3))) {
                $!jf_timeDelayHelper = $!jf_mediumBeatTimeDelayHelper;
            } else {
                $!jf_timeDelayHelper = $!jf_fastBeatTimeDelayHelper;
            }
        }
    }
    method paint_1($graphics is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        {
            my $index = 0;
            loop (; ($index < $!jf_max); JR.inc('INT', $index, 1)) {
            if ($!jf_timeDelayHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
                $!jf_animationInterface.paintXY_3($graphics, $!jf_xArray[$index], self.getY_0());
            }
        }
        }
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::health::HealthHudWidget', org::allbinary::game::ag::layer::hud::basic::health::HealthHudWidget);

