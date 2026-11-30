# Generated Code Do Not Modify
# package org.allbinary.game.combat.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::combat::weapon::SimpleWeaponProperties;
my $jci_WeaponProperties;
my $jsf_WeaponProperties__NULL_WEAPON_PROPERTIES = Any;
my $jsf_WeaponProperties__messageSent = False;
my $jsf_WeaponProperties__DAMAGE = 'Damage: ';
my $jsf_WeaponProperties__RANGE = 'Range: ';
my $jsf_WeaponProperties__RELOAD = 'Reload: ';

class org::allbinary::game::combat::weapon::WeaponProperties is org::allbinary::game::combat::weapon::SimpleWeaponProperties {
    has $.jf_reloadTime is rw = 0;
    has $.jf_targetingTime is rw = 0;
    has $.jf_speed is rw = Any;
    has $.jf_MAX is rw = 0;
    has $.jf_ZERO is rw = 0;

    submethod TWEAK() { $jci_WeaponProperties or org::allbinary::game::combat::weapon::WeaponProperties.jclinit; }

    method jclinit() {
        return if $jci_WeaponProperties;
        $jci_WeaponProperties = True;
        org::allbinary::game::combat::weapon::SimpleWeaponProperties.jclinit;
        $jsf_WeaponProperties__NULL_WEAPON_PROPERTIES = JR.c('org::allbinary::game::combat::weapon::WeaponProperties').new.jinit_WeaponProperties_5(0, 0, 0, 0, JR.i16(0));
    }
    method jsget_NULL_WEAPON_PROPERTIES() is rw { $jci_WeaponProperties or org::allbinary::game::combat::weapon::WeaponProperties.jclinit; $jsf_WeaponProperties__NULL_WEAPON_PROPERTIES }
    method jsget_messageSent() is rw { $jci_WeaponProperties or org::allbinary::game::combat::weapon::WeaponProperties.jclinit; $jsf_WeaponProperties__messageSent }
    method jsget_DAMAGE() is rw { $jci_WeaponProperties or org::allbinary::game::combat::weapon::WeaponProperties.jclinit; $jsf_WeaponProperties__DAMAGE }
    method jsget_RANGE() is rw { $jci_WeaponProperties or org::allbinary::game::combat::weapon::WeaponProperties.jclinit; $jsf_WeaponProperties__RANGE }
    method jsget_RELOAD() is rw { $jci_WeaponProperties or org::allbinary::game::combat::weapon::WeaponProperties.jclinit; $jsf_WeaponProperties__RELOAD }

    method initFields_WeaponProperties() {
        $!jf_speed = JR.c('org::allbinary::logic::math::BasicDecimal').jsget_ZERO_BIGDECIMAL;
        $!jf_MAX = 10240;
        $!jf_ZERO = 0;
        self;
    }
    method jinit_WeaponProperties_5($reloadTime is copy, $targetingTime is copy, $speed is copy, $damage is copy, $dissipation is copy) {
        self.jinit_SimpleWeaponProperties_0();
        self.initFields_WeaponProperties();
        if (((($speed < $!jf_MAX) && ($speed != 0)) && (!$jsf_WeaponProperties__messageSent))) {
            my $MESSAGE = 'Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ';
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($MESSAGE).appendlong_1($speed).toString_0(), self, $commonStrings.jf_CONSTRUCTOR);
            $jsf_WeaponProperties__messageSent = True;
        }
        self.setReloadTime_1($reloadTime);
        self.setTargetingTime_1($targetingTime);
        self.setDamage_1($damage);
        self.setDissipation_1($dissipation);
        self.setSpeed_1(JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1($speed));
        if (($dissipation != $!jf_ZERO)) {
            my $unscaledDamage = JR.i64($!jf_speed.getUnscaled_0() * $damage);
            my $scaledDissipation = JR.i32($dissipation * $!jf_speed.getScaledFactorValue_0());
            my $value = (JR.ldiv($unscaledDamage, $scaledDissipation));
            self.setRange_1(JR.idiv(JR.i32((JR.i64($value * 9))), 10));
        }
        self;
    }
    method setReloadTime_1($reloadTime is copy) {
        $!jf_reloadTime = $reloadTime;
    }
    method getReloadTime_0() {
        return $!jf_reloadTime;
    }
    method setTargetingTime_1($targetingTime is copy) {
        $!jf_targetingTime = $targetingTime;
    }
    method getTargetingTime_0() {
        return $!jf_targetingTime;
    }
    method getSpeed_0() {
        return $!jf_speed;
    }
    method setSpeed_1($speed is copy) {
        $!jf_speed = $speed;
    }
    method getDamageI_1($range is copy) {
        return JR.i32(self.getDamage_0() - (JR.idiv((JR.i32(self.getDissipation_0() * $range)), $!jf_speed.getScaled_0())));
    }
    method toStringArray_0() {
        my $index = 0;
        my $stringArray = JR.newArray(3, Any);
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringArray[JR.postInc('INT', $index, 1)] = $stringBuffer.append_1($jsf_WeaponProperties__DAMAGE).appendint_1(self.getDamage_0()).toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringArray[JR.postInc('INT', $index, 1)] = $stringBuffer.append_1($jsf_WeaponProperties__RANGE).appendint_1(self.getRange_0()).toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringArray[JR.postInc('INT', $index, 1)] = $stringBuffer.append_1($jsf_WeaponProperties__RELOAD).appendlong_1(self.getReloadTime_0()).toString_0();
        return $stringArray;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($jsf_WeaponProperties__DAMAGE).appendint_1(self.getDamage_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($jsf_WeaponProperties__RANGE).appendint_1(self.getRange_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($jsf_WeaponProperties__RELOAD).appendlong_1(self.getReloadTime_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::combat::weapon::WeaponProperties', org::allbinary::game::combat::weapon::WeaponProperties);

