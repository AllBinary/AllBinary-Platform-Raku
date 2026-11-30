# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::health::HealthInterface;
my $jci_Health;
my $jsf_Health__NULL_HEALTH = Any;
my $jsf_Health__NAME = 'Health Resource';
my $jsf_Health__HEALTH_LABEL = 'Health: ';
my $jsf_Health__MAX_HEALTH_LABEL = ' Max: ';

class org::allbinary::game::health::Health is java::lang::Object does org::allbinary::game::health::HealthInterface {
    has $.jf_health is rw = 0;
    has $.jf_maxHealth is rw = 0;
    has $.jf_healthListenerInterface is rw = Any;

    submethod TWEAK() { $jci_Health or org::allbinary::game::health::Health.jclinit; }

    method jclinit() {
        return if $jci_Health;
        $jci_Health = True;
        $jsf_Health__NULL_HEALTH = JR.c('org::allbinary::game::health::Health').new.jinit_Health_1(0);
    }
    method jsget_NULL_HEALTH() is rw { $jci_Health or org::allbinary::game::health::Health.jclinit; $jsf_Health__NULL_HEALTH }
    method jsget_NAME() is rw { $jci_Health or org::allbinary::game::health::Health.jclinit; $jsf_Health__NAME }
    method jsget_HEALTH_LABEL() is rw { $jci_Health or org::allbinary::game::health::Health.jclinit; $jsf_Health__HEALTH_LABEL }
    method jsget_MAX_HEALTH_LABEL() is rw { $jci_Health or org::allbinary::game::health::Health.jclinit; $jsf_Health__MAX_HEALTH_LABEL }

    method initFields_Health() {
        $!jf_healthListenerInterface = JR.c('org::allbinary::game::health::NullHealthListener').jsget_NULL_HEALTH_LISTENER;
        self;
    }
    method jinit_Health_1($maxHealth is copy) {
        self.jinit_Object_0();
        self.initFields_Health();
        self.setMaxHealth_1($maxHealth);
        self.setHealth_1($maxHealth);
        self;
    }
    method heal_1($ahealth is copy) {
        my $newHealth = JR.i32(self.getHealth_0() + $ahealth);
        if (($newHealth > self.getMaxHealth_0())) {
            self.setHealth_1(self.getMaxHealth_0());
        } else {
            self.setHealth_1($newHealth);
        }
    }
    method healMax_0() {
        self.setHealth_1(self.getMaxHealth_0());
    }
    method isDamaged_0() {
        if ((self.getHealth_0() != self.getMaxHealth_0())) {
            return True;
        } else {
            return False;
        }
    }
    method damage_1($ahealth is copy) {
        if (($ahealth < 0)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('******* Trying to heal when damaging. Damage: ');
            $stringBuffer.appendint_1($ahealth);
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            $stringBuffer.append_1(self.toString_0());
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($stringBuffer.toString_0(), self);
            return;
        }
        my $health = JR.i32(self.getHealth_0() - $ahealth);
        self.setHealth_1($health);
    }
    method isAlive_0() {
        if ((self.getHealth_0() <= 0)) {
            return False;
        } else {
            return True;
        }
    }
    method getMaxHealth_0() {
        return $!jf_maxHealth;
    }
    method setMaxHealth_1($maxHealth is copy) {
        $!jf_maxHealth = $maxHealth;
    }
    method setHealth_1($health is copy) {
        if (($health > self.getMaxHealth_0())) {
            $!jf_health = self.getMaxHealth_0();
        } elsif (($health < 0)) {
            $!jf_health = 0;
        } else {
            $!jf_health = $health;
        }
        if ((($!jf_healthListenerInterface).defined)) {
            $!jf_healthListenerInterface.onHealthChange_0();
        }
    }
    method getHealth_0() {
        return $!jf_health;
    }
    method addListener_1($healthGraphic is copy) {
        $!jf_healthListenerInterface = $healthGraphic;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($jsf_Health__HEALTH_LABEL);
        $stringBuffer.appendint_1($!jf_health);
        $stringBuffer.append_1($jsf_Health__MAX_HEALTH_LABEL);
        $stringBuffer.appendint_1($!jf_maxHealth);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::health::Health', org::allbinary::game::health::Health);

