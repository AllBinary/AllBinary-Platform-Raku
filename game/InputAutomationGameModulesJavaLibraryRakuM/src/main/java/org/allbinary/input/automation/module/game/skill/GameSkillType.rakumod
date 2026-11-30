# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameSkillType;
my $jsf_GameSkillType__MANA = Any;
my $jsf_GameSkillType__REPLENISH = Any;
my $jsf_GameSkillType__TIMED = Any;
my $jsf_GameSkillType__ATTACK = Any;
my $jsf_GameSkillType__TRANSPORT = Any;

class org::allbinary::input::automation::module::game::skill::GameSkillType is java::lang::Object {
    has $.jf_SPELL_GAME_SKILL_TYPE is rw = Any;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_GameSkillType or org::allbinary::input::automation::module::game::skill::GameSkillType.jclinit; }

    method jclinit() {
        return if $jci_GameSkillType;
        $jci_GameSkillType = True;
        $jsf_GameSkillType__MANA = JR.c('org::allbinary::input::automation::module::game::skill::GameSkillType').new.jinit_GameSkillType_1('Mana');
        $jsf_GameSkillType__REPLENISH = JR.c('org::allbinary::input::automation::module::game::skill::GameSkillType').new.jinit_GameSkillType_1('Replenish');
        $jsf_GameSkillType__TIMED = JR.c('org::allbinary::input::automation::module::game::skill::GameSkillType').new.jinit_GameSkillType_1('Timed');
        $jsf_GameSkillType__ATTACK = JR.c('org::allbinary::input::automation::module::game::skill::GameSkillType').new.jinit_GameSkillType_1('Attack');
        $jsf_GameSkillType__TRANSPORT = JR.c('org::allbinary::input::automation::module::game::skill::GameSkillType').new.jinit_GameSkillType_1('Transport');
    }
    method jsget_MANA() is rw { $jci_GameSkillType or org::allbinary::input::automation::module::game::skill::GameSkillType.jclinit; $jsf_GameSkillType__MANA }
    method jsget_REPLENISH() is rw { $jci_GameSkillType or org::allbinary::input::automation::module::game::skill::GameSkillType.jclinit; $jsf_GameSkillType__REPLENISH }
    method jsget_TIMED() is rw { $jci_GameSkillType or org::allbinary::input::automation::module::game::skill::GameSkillType.jclinit; $jsf_GameSkillType__TIMED }
    method jsget_ATTACK() is rw { $jci_GameSkillType or org::allbinary::input::automation::module::game::skill::GameSkillType.jclinit; $jsf_GameSkillType__ATTACK }
    method jsget_TRANSPORT() is rw { $jci_GameSkillType or org::allbinary::input::automation::module::game::skill::GameSkillType.jclinit; $jsf_GameSkillType__TRANSPORT }

    method initFields_GameSkillType() {
        $!jf_SPELL_GAME_SKILL_TYPE = 'SpellGameSkillType: ';
        self;
    }
    method jinit_GameSkillType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_GameSkillType();
        self.setName_1($name);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method toString_0() {
        return (JR.s($!jf_SPELL_GAME_SKILL_TYPE) ~ JR.s(self.getName_0()));
    }
}


JR.register('org::allbinary::input::automation::module::game::skill::GameSkillType', org::allbinary::input::automation::module::game::skill::GameSkillType);

