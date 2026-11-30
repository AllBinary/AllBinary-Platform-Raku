# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameConfigurationUtil;
my $jsf_GameConfigurationUtil__instance = Any;

class org::allbinary::game::configuration::GameConfigurationUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_GAUGE_UPDATE is rw = Any;
    has $.jf_FROM is rw = Any;
    has $.jf_TO is rw = Any;
    has $.jf_COMPETITION_VALUE is rw = 0;

    submethod TWEAK() { $jci_GameConfigurationUtil or org::allbinary::game::configuration::GameConfigurationUtil.jclinit; }

    method jclinit() {
        return if $jci_GameConfigurationUtil;
        $jci_GameConfigurationUtil = True;
        $jsf_GameConfigurationUtil__instance = JR.c('org::allbinary::game::configuration::GameConfigurationUtil').new.jinit_GameConfigurationUtil_0();
    }
    method jsget_instance() is rw { $jci_GameConfigurationUtil or org::allbinary::game::configuration::GameConfigurationUtil.jclinit; $jsf_GameConfigurationUtil__instance }

    method initFields_GameConfigurationUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_GAUGE_UPDATE = 'Gauge Update: ';
        $!jf_FROM = ' from: ';
        $!jf_TO = ' to: ';
        $!jf_COMPETITION_VALUE = 1;
        self;
    }

    method jinit_GameConfigurationUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameConfigurationUtil();
        self;
    }
    method getInstance_0() {
        $jci_GameConfigurationUtil or org::allbinary::game::configuration::GameConfigurationUtil.jclinit;
        return $jsf_GameConfigurationUtil__instance;
    }
    method change_2($gameOptionsForm is copy, $gauge is copy) {
        self.update_1($gauge);
        my $gameConfigurationSingleton = JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').getInstance_0();
        my $gameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($gauge.getLabel_0());
        self.updateChallange_2($gameOptionsForm, $gameConfiguration);
    }
    method update_1($gauge is copy) {
        my $gameConfigurationSingleton = JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').getInstance_0();
        my $gameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($gauge.getLabel_0());
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $value = $smallIntegerSingletonFactory.getAt_1(JR.arith('PLUS', $gauge.getValue_0(), $gameConfiguration.getMinValue_0().intValue_0()));
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_GAUGE_UPDATE);
        $stringBuffer.append_1($gameConfiguration.getName_0());
        $stringBuffer.append_1($!jf_FROM);
        $stringBuffer.appendint_1($gameConfiguration.getValue_0().intValue_0());
        $stringBuffer.append_1($!jf_TO);
        $stringBuffer.appendint_1($value.intValue_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_UPDATE);
        $gameConfiguration.setValue_1($value);
    }
    method setDefault_1($gauge is copy) {
        my $gameConfigurationSingleton = JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').getInstance_0();
        my $gameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($gauge.getLabel_0());
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Gauge Default: ');
        $stringBuffer.append_1($gameConfiguration.getName_0());
        $stringBuffer.append_1($!jf_TO);
        $stringBuffer.appendint_1($gameConfiguration.getDefaultValue_0().intValue_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'setDefault');
        $gauge.setValue_1(JR.i32($gameConfiguration.getDefaultValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()));
        $gameConfiguration.setValue_1($gameConfiguration.getDefaultValue_0());
    }
    method updateChallange_2($gameOptionsForm is copy, $gameConfiguration is copy) {
        my $gameConfigurationSingleton = JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').getInstance_0();
        my $gameConfigurationCentral = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0();
        if ((JR.same($gameConfiguration, $gameConfigurationCentral.jf_CHALLENGE_LEVEL))) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'updateChallange');
            $gameConfigurationCentral.jf_COLLIDE_DAMAGE.setValue_1($gameConfiguration.getValue_0());
            $gameConfigurationCentral.jf_ATTACK_CHALLENGE_LEVEL.setValue_1($gameConfiguration.getValue_0());
            $gameConfigurationCentral.jf_DURABILITY_CHALLENGE_LEVEL.setValue_1($gameConfiguration.getValue_0());
            $gameConfigurationCentral.jf_SPEED_CHALLENGE_LEVEL.setValue_1($gameConfiguration.getValue_0());
            my $size = $gameOptionsForm.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $item = $gameOptionsForm.get_1($index);
                if (JR.instanceOf($item, JR.c('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                    my $gauge = $item;
                    my $name = $item.getLabel_0();
                    my $nextGameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($name);
                    if ((JR.same($nextGameConfiguration, $gameConfigurationCentral.jf_COLLIDE_DAMAGE))) {
                        $gauge.setValue_1(JR.i32($gameConfigurationCentral.jf_COLLIDE_DAMAGE.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()));
                    } elsif ((JR.same($nextGameConfiguration, $gameConfigurationCentral.jf_DURABILITY_CHALLENGE_LEVEL))) {
                        $gauge.setValue_1(JR.i32($gameConfigurationCentral.jf_DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()));
                    } elsif ((JR.same($nextGameConfiguration, $gameConfigurationCentral.jf_ATTACK_CHALLENGE_LEVEL))) {
                        $gauge.setValue_1(JR.i32($gameConfigurationCentral.jf_ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()));
                    } elsif ((JR.same($nextGameConfiguration, $gameConfigurationCentral.jf_SPEED_CHALLENGE_LEVEL))) {
                        $gauge.setValue_1(JR.i32($gameConfigurationCentral.jf_SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()));
                    }
                }
            }
            }
        }
    }
    method updateCompetitionValue_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'updateCompetitionValue');
        my $gameConfigurationCentral = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0();
        $!jf_COMPETITION_VALUE = JR.i32(JR.i32(JR.i32($gameConfigurationCentral.jf_COLLIDE_DAMAGE.getValue_0().intValue_0() + $gameConfigurationCentral.jf_ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0()) + $gameConfigurationCentral.jf_DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0()) + $gameConfigurationCentral.jf_SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0());
        $!jf_COMPETITION_VALUE = (JR.shr($!jf_COMPETITION_VALUE, 2));
    }
    method getCompetitionValue_0() {
        return $!jf_COMPETITION_VALUE;
    }
}


JR.register('org::allbinary::game::configuration::GameConfigurationUtil', org::allbinary::game::configuration::GameConfigurationUtil);

