# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_Aggression;

class org::allbinary::game::layer::Aggression is java::lang::Object {
    has $.jf_ram is rw = Any;
    has $.jf_projectile is rw = Any;
    has $.jf_drops is rw = Any;

    submethod TWEAK() { $jci_Aggression or org::allbinary::game::layer::Aggression.jclinit; }

    method jclinit() {
        return if $jci_Aggression;
        $jci_Aggression = True;
    }

    method initFields_Aggression() {
        $!jf_ram = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
        $!jf_projectile = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
        $!jf_drops = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
        self;
    }
    method jinit_Aggression_3($ram is copy, $projectile is copy, $drops is copy) {
        self.jinit_Object_0();
        self.initFields_Aggression();
        self.setRam_1($ram);
        self.setProjectile_1($projectile);
        self.setDrops_1($drops);
        self;
    }
    method getRam_0() {
        return $!jf_ram;
    }
    method setRam_1($ram is copy) {
        $!jf_ram = $ram;
    }
    method getProjectile_0() {
        return $!jf_projectile;
    }
    method setProjectile_1($projectile is copy) {
        $!jf_projectile = $projectile;
    }
    method getDrops_0() {
        return $!jf_drops;
    }
    method setDrops_1($drops is copy) {
        $!jf_drops = $drops;
    }
}


JR.register('org::allbinary::game::layer::Aggression', org::allbinary::game::layer::Aggression);

