# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Gauge;
my $jci_GameConfigurationGauge;

class org::allbinary::game::configuration::GameConfigurationGauge is javax::microedition::lcdui::Gauge {

    submethod TWEAK() { $jci_GameConfigurationGauge or org::allbinary::game::configuration::GameConfigurationGauge.jclinit; }

    method jclinit() {
        return if $jci_GameConfigurationGauge;
        $jci_GameConfigurationGauge = True;
        javax::microedition::lcdui::Gauge.jclinit;
    }

    method initFields_GameConfigurationGauge() {
        self;
    }
    method jinit_GameConfigurationGauge_1($gameConfiguration is copy) {
        self.jinit_Gauge_4($gameConfiguration.getName_0(), $gameConfiguration.isModifiable_0().booleanValue_0(), JR.i32($gameConfiguration.getMaxValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()), JR.i32($gameConfiguration.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()));
        self.initFields_GameConfigurationGauge();
        self;
    }
}


JR.register('org::allbinary::game::configuration::GameConfigurationGauge', org::allbinary::game::configuration::GameConfigurationGauge);

