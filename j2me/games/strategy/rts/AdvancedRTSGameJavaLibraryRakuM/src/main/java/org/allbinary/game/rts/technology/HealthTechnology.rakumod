# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSInterface;
my $jci_HealthTechnology;

class org::allbinary::game::rts::technology::HealthTechnology is java::lang::Object does org::allbinary::game::layer::RTSInterface {
    has $.jf_level is rw = 0;
    has $.jf_maxLevel is rw = 0;

    submethod TWEAK() { $jci_HealthTechnology or org::allbinary::game::rts::technology::HealthTechnology.jclinit; }

    method jclinit() {
        return if $jci_HealthTechnology;
        $jci_HealthTechnology = True;
    }

    method initFields_HealthTechnology() {
        self;
    }
    method jinit_HealthTechnology_1($maxLevel is copy) {
        self.jinit_Object_0();
        self.initFields_HealthTechnology();
        $!jf_maxLevel = $maxLevel;
        self;
    }
    method isCompleted_0() {
        return False;
    }
    method getPercentComplete_0() {
        return 0;
    }
    method getLevel_0() {
        return $!jf_level;
    }
    method getMaxLevel_0() {
        return $!jf_maxLevel;
    }
    method getCost_0() {
        return 0;
    }
    method downgrade_0() {
    }
    method getDowngradeCost_0() {
        return 0;
    }
    method isDowngradeable_0() {
        return False;
    }
    method getUpgradeCost_0() {
        return JR.i32((JR.i32(self.getLevel_0() * self.getLevel_0())) * 1000);
    }
    method isUpgradeable_0() {
        if ((self.getLevel_0() < self.getMaxLevel_0())) {
            return True;
        } else {
            return False;
        }
    }
    method upgrade_0() {
        JR.inc('INT', $!jf_level, 1);
        my $unitTechnologySingletonFactory = JR.c('org::allbinary::game::rts::technology::UnitTechnologySingletonFactory').getInstance_0();
        $unitTechnologySingletonFactory.setHealth_1(JR.i32($unitTechnologySingletonFactory.getHealth_0() + (JR.i32(self.getLevel_0() * 100))));
    }
    method isSelfUpgradeable_0() {
        return False;
    }
}


JR.register('org::allbinary::game::rts::technology::HealthTechnology', org::allbinary::game::rts::technology::HealthTechnology);

