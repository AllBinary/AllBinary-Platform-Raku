# Generated Code Do Not Modify
# package org.allbinary.game.physics.acceleration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GravityUtil;
my $jsf_GravityUtil__instance = Any;

class org::allbinary::game::physics::acceleration::GravityUtil is java::lang::Object {
    has $.jf_GAME_GRAVITY_VELOCITY is rw = 0;
    has $.jf_MAX_GAME_VELOCITY is rw = 0;

    submethod TWEAK() { $jci_GravityUtil or org::allbinary::game::physics::acceleration::GravityUtil.jclinit; }

    method jclinit() {
        return if $jci_GravityUtil;
        $jci_GravityUtil = True;
        $jsf_GravityUtil__instance = JR.c('org::allbinary::game::physics::acceleration::GravityUtil').new.jinit_GravityUtil_0();
    }
    method jsget_instance() is rw { $jci_GravityUtil or org::allbinary::game::physics::acceleration::GravityUtil.jclinit; $jsf_GravityUtil__instance }

    method initFields_GravityUtil() {
        $!jf_GAME_GRAVITY_VELOCITY = 1800;
        $!jf_MAX_GAME_VELOCITY = 18000;
        self;
    }

    method jinit_GravityUtil_0() {
        self.jinit_Object_0();
        self.initFields_GravityUtil();
        self;
    }
    method getInstance_0() {
        $jci_GravityUtil or org::allbinary::game::physics::acceleration::GravityUtil.jclinit;
        return $jsf_GravityUtil__instance;
    }
    method process_2($velocityProperties is copy, $customGravity is copy) {
        $velocityProperties.getVelocityYBasicDecimalP_0().addint_1($customGravity);
    }
}


JR.register('org::allbinary::game::physics::acceleration::GravityUtil', org::allbinary::game::physics::acceleration::GravityUtil);

