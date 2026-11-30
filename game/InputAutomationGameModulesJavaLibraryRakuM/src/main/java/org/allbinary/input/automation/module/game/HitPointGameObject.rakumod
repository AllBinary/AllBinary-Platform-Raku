# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::game::MeteredGameObject;
need org::allbinary::input::automation::module::game::HitPointGameObjectInterface;
my $jci_HitPointGameObject;

class org::allbinary::input::automation::module::game::HitPointGameObject is org::allbinary::input::automation::module::game::MeteredGameObject does org::allbinary::input::automation::module::game::HitPointGameObjectInterface {
    has $.jf_damaged is rw = False;
    has $.jf_closeDeath is rw = False;
    has $.jf_HP_LABEL is rw = Any;
    has $.jf_IS_DAMAGED_LABEL is rw = Any;
    has $.jf_IS_CLOSE_DEATH_LABEL is rw = Any;

    submethod TWEAK() { $jci_HitPointGameObject or org::allbinary::input::automation::module::game::HitPointGameObject.jclinit; }

    method jclinit() {
        return if $jci_HitPointGameObject;
        $jci_HitPointGameObject = True;
        org::allbinary::input::automation::module::game::MeteredGameObject.jclinit;
    }

    method initFields_HitPointGameObject() {
        $!jf_damaged = False;
        $!jf_closeDeath = False;
        $!jf_HP_LABEL = 'HP: ';
        $!jf_IS_DAMAGED_LABEL = 'isDamaged: ';
        $!jf_IS_CLOSE_DEATH_LABEL = 'isCloseDeath: ';
        self;
    }
    method jinit_HitPointGameObject_4($bufferedImage is copy, $minX is copy, $maxX is copy, $y is copy) {
        self.jinit_MeteredGameObject_4($bufferedImage, $minX, $maxX, $y);
        self.initFields_HitPointGameObject();
        if ((self.getRatios_0()[JR.i32($bufferedImage.elems - 1)].doubleValue_0() < JR.d(JR.f32(1.0e0)))) {
            self.setDamaged_1(True);
        } else {
            self.setDamaged_1(False);
        }
        if ((self.getRatios_0()[JR.i32($bufferedImage.elems - 1)].doubleValue_0() > JR.d(JR.f32(0.25e0)))) {
            $!jf_closeDeath = False;
        } else {
            $!jf_closeDeath = True;
        }
        self;
    }
    method isMoreThan_1($aFloat is copy) {
        if ((self.getRatios_0()[JR.i32(self.getRatios_0().elems - 1)].doubleValue_0() > JR.d($aFloat))) {
            return True;
        } else {
            return False;
        }
    }
    method isCloseDeath_0() {
        return $!jf_closeDeath;
    }
    method setCloseDeath_1($closeDeath is copy) {
        $!jf_closeDeath = $closeDeath;
    }
    method isDamaged_0() {
        return $!jf_damaged;
    }
    method setDamaged_1($damaged is copy) {
        $!jf_damaged = $damaged;
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_HP_LABEL);
        $stringBuffer.append_1(self.org::allbinary::input::automation::module::game::MeteredGameObject::toString_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1($!jf_IS_DAMAGED_LABEL);
        $stringBuffer.appendboolean_1(self.isDamaged_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1($!jf_IS_CLOSE_DEATH_LABEL);
        $stringBuffer.appendboolean_1(self.isCloseDeath_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::automation::module::game::HitPointGameObject', org::allbinary::input::automation::module::game::HitPointGameObject);

