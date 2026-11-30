# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
my $jci_DamageUtil;
my $jsf_DamageUtil__instance = Any;

class org::allbinary::game::combat::damage::DamageUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_COLLIDE is rw = Any;

    submethod TWEAK() { $jci_DamageUtil or org::allbinary::game::combat::damage::DamageUtil.jclinit; }

    method jclinit() {
        return if $jci_DamageUtil;
        $jci_DamageUtil = True;
        $jsf_DamageUtil__instance = JR.c('org::allbinary::game::combat::damage::DamageUtil').new.jinit_DamageUtil_0();
    }
    method jsget_instance() is rw { $jci_DamageUtil or org::allbinary::game::combat::damage::DamageUtil.jclinit; $jsf_DamageUtil__instance }

    method initFields_DamageUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_COLLIDE = 'collide';
        self;
    }
    method getInstance_0() {
        $jci_DamageUtil or org::allbinary::game::combat::damage::DamageUtil.jclinit;
        return $jsf_DamageUtil__instance;
    }
    method jinit_DamageUtil_0() {
        self.jinit_Object_0();
        self.initFields_DamageUtil();
        self;
    }
    method process_2($damageableInterface is copy, $damageableInterface2 is copy) {
        $damageableInterface.damage_2($damageableInterface2.getDamage_1(0), 0);
    }
    method debugDamage_2($collidableInterfaceCompositeInterface1 is copy, $collidableInterfaceCompositeInterface is copy) {
        my $collidableDestroyableDamageableLayer = $collidableInterfaceCompositeInterface;
        my $damage = $collidableDestroyableDamageableLayer.getDamage_1(0);
        if (($damage > 20000)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Collision ');
            $stringBuffer.append_1($collidableInterfaceCompositeInterface1.toString_0());
            $stringBuffer.append_1(' with: ');
            $stringBuffer.append_1($collidableInterfaceCompositeInterface.toString_0());
            $stringBuffer.append_1(' damage: ');
            $stringBuffer.appendint_1($damage);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), $collidableInterfaceCompositeInterface1, $!jf_COLLIDE);
        }
    }
}


JR.register('org::allbinary::game::combat::damage::DamageUtil', org::allbinary::game::combat::damage::DamageUtil);

