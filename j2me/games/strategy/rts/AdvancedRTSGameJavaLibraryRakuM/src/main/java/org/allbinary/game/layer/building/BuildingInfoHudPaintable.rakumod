# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::SelectionHudPaintable;
need org::allbinary::game::ag::layer::hud::basic::NumberStringHud;
my $jci_BuildingInfoHudPaintable;
my $jsf_BuildingInfoHudPaintable__instance = Any;
my $jci_BuildingInfoHudPaintable_BuildingNumberHud;

class org::allbinary::game::layer::building::BuildingInfoHudPaintable is org::allbinary::game::layer::SelectionHudPaintable {
    has $.jf_logUtil is rw = Any;
    has $.jf_HEALTH is rw = Any;
    has $.jf_productivityHud is rw = Any;
    has $.jf_efficiencyHud is rw = Any;
    has $.jf_healthHud is rw = Any;
    has $.jf_maxHealthHud is rw = Any;
    has $.jf_rtsLayer is rw = Any;
    has $.jf_currentHealth is rw = 0;

    submethod TWEAK() { $jci_BuildingInfoHudPaintable or org::allbinary::game::layer::building::BuildingInfoHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_BuildingInfoHudPaintable;
        $jci_BuildingInfoHudPaintable = True;
        org::allbinary::game::layer::SelectionHudPaintable.jclinit;
        $jsf_BuildingInfoHudPaintable__instance = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable').new.jinit_BuildingInfoHudPaintable_0();
    }
    method jsget_instance() is rw { $jci_BuildingInfoHudPaintable or org::allbinary::game::layer::building::BuildingInfoHudPaintable.jclinit; $jsf_BuildingInfoHudPaintable__instance }

    method initFields_BuildingInfoHudPaintable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_HEALTH = 'Health:';
        $!jf_rtsLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        $!jf_currentHealth = 0;
        self;
    }
    method getInstance_0() {
        $jci_BuildingInfoHudPaintable or org::allbinary::game::layer::building::BuildingInfoHudPaintable.jclinit;
        return $jsf_BuildingInfoHudPaintable__instance;
    }
    method jinit_BuildingInfoHudPaintable_0() {
        self.jinit_SelectionHudPaintable_0();
        self.initFields_BuildingInfoHudPaintable();
        my $numberStringHudFactory = JR.c('org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory').getInstance_0();
        my $productivityHud = $numberStringHudFactory.jf_NULL_NUMBER_STRING_HUD;
        my $efficiencyHud = $numberStringHudFactory.jf_NULL_NUMBER_STRING_HUD;
        my $healthHud = $numberStringHudFactory.jf_NULL_NUMBER_STRING_HUD;
        my $maxHealthHud = $numberStringHudFactory.jf_NULL_NUMBER_STRING_HUD;
        {
            my $basicHudFactory = JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0();
            my $basicColor = self.getBasicColorP_0();
            my $textX = self.jf_textX;
            my $y = self.jf_y;
            $productivityHud = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud').new.jinit_BuildingInfoHudPaintable_BuildingNumberHud_9('Productivity:', 999, $basicHudFactory, $basicColor, $textX, $y, 1, 0, True);
            $efficiencyHud = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud').new.jinit_BuildingInfoHudPaintable_BuildingNumberHud_9('Efficiency:', 999, $basicHudFactory, $basicColor, $textX, $y, 2, 0, False);
            $healthHud = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud').new.jinit_BuildingInfoHudPaintable_BuildingNumberHud_9($!jf_HEALTH, 99999, $basicHudFactory, $basicColor, $textX, $y, 3, 0, True);
            $maxHealthHud = JR.c('org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud').new.jinit_BuildingInfoHudPaintable_BuildingNumberHud_9('/ ', 99999, $basicHudFactory, $basicColor, $textX, $y, 3, JR.i32($!jf_HEALTH.length_0() + 1), False);
            CATCH { default {
                my $jcaughtN79819 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79819, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79819;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN79819);
                }
            } }
        }
        $!jf_productivityHud = $productivityHud;
        $!jf_efficiencyHud = $efficiencyHud;
        $!jf_healthHud = $healthHud;
        $!jf_maxHealthHud = $maxHealthHud;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        my $totalLength = JR.i32($!jf_HEALTH.length_0() + JR.c('org::allbinary::logic::math::MathUtil').getInstance_0().getTotalDigits_1($!jf_currentHealth));
        $!jf_maxHealthHud.setX_1(JR.arith('PLUS', self.jf_textX, JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, $totalLength)));
        self.jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::setBasicColorP_1($basicColor);
        $!jf_productivityHud.setBasicColorP_1($basicColor);
        $!jf_efficiencyHud.setBasicColorP_1($basicColor);
        $!jf_healthHud.setBasicColorP_1($basicColor);
        $!jf_maxHealthHud.setBasicColorP_1($basicColor);
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::paint_1($graphics);
        self.jf_myFontProcessor.process_1($graphics);
        $!jf_productivityHud.paint_1($graphics);
        $!jf_efficiencyHud.paint_1($graphics);
        $!jf_healthHud.paint_1($graphics);
        $!jf_maxHealthHud.paint_1($graphics);
        self.getAnimationInterface_0().paintXY_3($graphics, self.jf_imageX, self.jf_y);
    }
    method updateSelectionInfo_0() {
        my $buildingLayer = $!jf_rtsLayer;
        self.setName_1($buildingLayer.getName_0());
        self.setAnimationInterface_1($buildingLayer.getVerticleBuildAnimationInterface_0());
        $!jf_productivityHud.set_1($buildingLayer.getProductivity_0());
        $!jf_efficiencyHud.set_1(JR.idiv($buildingLayer.getEfficiency_0(), 100));
        $!jf_currentHealth = $buildingLayer.getHealthInterface_0().getHealth_0();
        $!jf_healthHud.set_1($!jf_currentHealth);
        self.jf_myFontProcessor = self.jf_updateMyFontProcessor;
        $!jf_maxHealthHud.set_1($buildingLayer.getHealthInterface_0().getMaxHealth_0());
    }
    method setRtsLayer_1($rtsLayer is copy) {
        $!jf_rtsLayer = $rtsLayer;
    }
}

class org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud is org::allbinary::game::ag::layer::hud::basic::NumberStringHud {
    has $.jf_baseTextX is rw = 0;
    has $.jf_baseY is rw = 0;
    has $.jf_row is rw = 0;
    has $.jf_prefixLength is rw = 0;
    has $.jf_positionBeforeMeasurement is rw = False;

    submethod TWEAK() { $jci_BuildingInfoHudPaintable_BuildingNumberHud or org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud.jclinit; }

    method jclinit() {
        return if $jci_BuildingInfoHudPaintable_BuildingNumberHud;
        $jci_BuildingInfoHudPaintable_BuildingNumberHud = True;
        org::allbinary::game::ag::layer::hud::basic::NumberStringHud.jclinit;
    }

    method initFields_BuildingInfoHudPaintable_BuildingNumberHud() {
        self;
    }
        method jinit_BuildingInfoHudPaintable_BuildingNumberHud_9($label is copy, $maximum is copy, $basicHudFactory is copy, $basicColor is copy, $baseTextX is copy, $baseY is copy, $row is copy, $prefixLength is copy, $positionBeforeMeasurement is copy) {
            self.jinit_NumberStringHud_6($label, $maximum, $basicHudFactory.jf_ABSOLUTE, $basicHudFactory.jf_HORIZONTAL, 0, $basicColor);
            self.initFields_BuildingInfoHudPaintable_BuildingNumberHud();
            $!jf_baseTextX = $baseTextX;
            $!jf_baseY = $baseY;
            $!jf_row = $row;
            $!jf_prefixLength = $prefixLength;
            $!jf_positionBeforeMeasurement = $positionBeforeMeasurement;
            self;
        }
        method updateMeasurement_1($graphics is copy) {
            if ((!$!jf_positionBeforeMeasurement)) {
                self.org::allbinary::game::ag::layer::hud::basic::NumberStringHud::updateMeasurement_1($graphics);
            }
            my $font = $graphics.getFont_0();
            self.jf_updateMaxWidth = JR.i32($!jf_baseTextX + JR.i32($!jf_prefixLength * $font.getHeight_0()));
            self.jf_updateMaxHeight = JR.i32($!jf_baseY + JR.i32($!jf_row * $font.getHeight_0()));
            if ($!jf_positionBeforeMeasurement) {
                self.org::allbinary::game::ag::layer::hud::basic::NumberStringHud::updateMeasurement_1($graphics);
            }
        }
}


JR.register('org::allbinary::game::layer::building::BuildingInfoHudPaintable', org::allbinary::game::layer::building::BuildingInfoHudPaintable);
JR.register('org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud', org::allbinary::game::layer::building::BuildingInfoHudPaintable_BuildingNumberHud);

