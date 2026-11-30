# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::velocity::BasicVelocityInterface;
my $jci_VelocityInterface;

role org::allbinary::game::physics::velocity::VelocityInterface does org::allbinary::game::physics::velocity::BasicVelocityInterface {
}

class org::allbinary::game::physics::velocity::VelocityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VelocityInterface;
        $jci_VelocityInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::game::physics::velocity::VelocityInterface', org::allbinary::game::physics::velocity::VelocityInterface);
JR.register('org::allbinary::game::physics::velocity::VelocityInterface_jstatics', org::allbinary::game::physics::velocity::VelocityInterface_jstatics);
#jdeclare: getMaxForwardVelocity_0 getMaxReverseVelocity_0 limitMaxXYForwardVelocity_0 limitMaxXYReverseVelocity_0 limitXYToForwardAndReverseMaxVelocity_0 limitMaxXYVelocity_1 setMaxForwardVelocity_1 setMaxReverseVelocity_1

