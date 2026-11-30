# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSInterface;
my $jci_ReloadTechnology;

class org::allbinary::game::rts::technology::ReloadTechnology is java::lang::Object does org::allbinary::game::layer::RTSInterface {
    has $.jf_level is rw = 0;
    has $.jf_maxLevel is rw = 0;

    submethod TWEAK() { $jci_ReloadTechnology or org::allbinary::game::rts::technology::ReloadTechnology.jclinit; }

    method jclinit() {
        return if $jci_ReloadTechnology;
        $jci_ReloadTechnology = True;
    }

    method initFields_ReloadTechnology() {
        self;
    }
    method jinit_ReloadTechnology_1($maxLevel is copy) {
        self.jinit_Object_0();
        self.initFields_ReloadTechnology();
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
        $unitTechnologySingletonFactory.setReload_1(JR.i32($unitTechnologySingletonFactory.getReload_0() + (JR.i32(self.getLevel_0() * 10))));
    }
    method isSelfUpgradeable_0() {
        return False;
    }
}


JR.register('org::allbinary::game::rts::technology::ReloadTechnology', org::allbinary::game::rts::technology::ReloadTechnology);

