# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameConfigurationCentral;
my $jsf_GameConfigurationCentral__SINGLETON = Any;

class org::allbinary::game::configuration::GameConfigurationCentral is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_SCALE is rw = Any;
    has $.jf_ORIENTATION is rw = Any;
    has $.jf_SENSOR_UPDATE_RATE is rw = Any;
    has $.jf_VIBRATION is rw = Any;
    has $.jf_CHALLENGE_LEVEL is rw = Any;
    has $.jf_COLLIDE_DAMAGE is rw = Any;
    has $.jf_DURABILITY_CHALLENGE_LEVEL is rw = Any;
    has $.jf_SPEED_CHALLENGE_LEVEL is rw = Any;
    has $.jf_ATTACK_CHALLENGE_LEVEL is rw = Any;
    has $.jf_CONTROL_LEVEL is rw = Any;
    has $.jf_PLAYER_INPUT_WAIT is rw = Any;
    has $.jf_SPEED is rw = Any;
    has $.jf_SOUND_VOLUME is rw = Any;
    has $.jf_MAX_GAME_OBJECTS is rw = Any;
    has $.jf_MAX_LAYERS is rw = Any;
    has $.jf_gameControlFidelity is rw = 0;

    submethod TWEAK() { $jci_GameConfigurationCentral or org::allbinary::game::configuration::GameConfigurationCentral.jclinit; }

    method jclinit() {
        return if $jci_GameConfigurationCentral;
        $jci_GameConfigurationCentral = True;
        $jsf_GameConfigurationCentral__SINGLETON = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_SINGLETON() is rw { $jci_GameConfigurationCentral or org::allbinary::game::configuration::GameConfigurationCentral.jclinit; $jsf_GameConfigurationCentral__SINGLETON }

    method initFields_GameConfigurationCentral() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameControlFidelity = 36;
        self;
    }
    method getInstance_0() {
        $jci_GameConfigurationCentral or org::allbinary::game::configuration::GameConfigurationCentral.jclinit;
        if ((JR.same($jsf_GameConfigurationCentral__SINGLETON, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameConfigurationCentral__SINGLETON = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').new.jinit_GameConfigurationCentral_0();
        }
        return $jsf_GameConfigurationCentral__SINGLETON;
    }
    method jinit_GameConfigurationCentral_0() {
        self.jinit_Object_0();
        self.initFields_GameConfigurationCentral();
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        $!jf_SCALE = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Scale', $smallIntegerSingletonFactory.getAt_1(2), $smallIntegerSingletonFactory.getAt_1(2), $smallIntegerSingletonFactory.getAt_1(3));
        $!jf_ORIENTATION = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Orientation', $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(8));
        $!jf_SENSOR_UPDATE_RATE = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Sensor Update Rate', $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(3));
        $!jf_VIBRATION = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Vibration', $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(3));
        $!jf_CHALLENGE_LEVEL = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Global Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_COLLIDE_DAMAGE = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Collide Damage Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_DURABILITY_CHALLENGE_LEVEL = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Enemy Durability Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_SPEED_CHALLENGE_LEVEL = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Enemy Speed Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_ATTACK_CHALLENGE_LEVEL = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Enemy Attack Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_CONTROL_LEVEL = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Control Fidelity', $smallIntegerSingletonFactory.getAt_1(5), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_PLAYER_INPUT_WAIT = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Input Wait', $smallIntegerSingletonFactory.getAt_1(5), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_SPEED = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Game Speed (Device Specific)', $smallIntegerSingletonFactory.getAt_1(5), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_SOUND_VOLUME = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Sound Volume', $smallIntegerSingletonFactory.getAt_1(6), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(10));
        $!jf_MAX_GAME_OBJECTS = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Max Game Objects', $smallIntegerSingletonFactory.getAt_1(20), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(50));
        $!jf_MAX_LAYERS = JR.c('org::allbinary::game::configuration::GameConfiguration').new.jinit_GameConfiguration_4('Max Layers', $smallIntegerSingletonFactory.getAt_1(20), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(50));
        self;
    }
    method load_1($abeClientInformation is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
            my $keyValuePersistance = JR.c('org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton').getInstance_0();
            $keyValuePersistance.clear_0();
            $keyValuePersistance.loadAll_1($abeClientInformation);
            my $list = $keyValuePersistance.getIds_0();
            if (($list.size_0() > 0)) {
                my $hashtable = $keyValuePersistance.get_1(0);
                my $anyType = $!jf_SCALE.getName_0();
                my $value = $hashtable.get_1($anyType);
                $!jf_SCALE.setValue_1($smallIntegerSingletonFactory.getAt_1(JR.c('java::lang::Integer').valueOf_1($value).intValue_0()));
            } else {
                $!jf_logUtil.putF_3('No Game Configuration To Load', self, $commonStrings.jf_LOAD);
            }
            CATCH { default {
                my $jcaughtN72308 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72308, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72308;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_LOAD, $e);
                } else {
                    JR.throw($jcaughtN72308);
                }
            } }
        }
    }
    method setGameControlFidelity_1($gameControlFidelity is copy) {
        $!jf_gameControlFidelity = $gameControlFidelity;
    }
    method getGameControlFidelity_0() {
        return $!jf_gameControlFidelity;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_SCALE.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_SCALE.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_ORIENTATION.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_ORIENTATION.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_SENSOR_UPDATE_RATE.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_SENSOR_UPDATE_RATE.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_VIBRATION.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_VIBRATION.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_CHALLENGE_LEVEL.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_CHALLENGE_LEVEL.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_COLLIDE_DAMAGE.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_COLLIDE_DAMAGE.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_DURABILITY_CHALLENGE_LEVEL.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_SPEED_CHALLENGE_LEVEL.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_ATTACK_CHALLENGE_LEVEL.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_CONTROL_LEVEL.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_CONTROL_LEVEL.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_SPEED.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_SPEED.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_MAX_GAME_OBJECTS.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_MAX_GAME_OBJECTS.getValue_0().intValue_0());
        $stringBuffer.append_1($commonStrings.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_MAX_LAYERS.getName_0());
        $stringBuffer.append_1($commonStrings.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_MAX_LAYERS.getValue_0().intValue_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::configuration::GameConfigurationCentral', org::allbinary::game::configuration::GameConfigurationCentral);

