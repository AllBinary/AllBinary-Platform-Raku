# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameSkill;
my $jsf_GameSkill__hashMap = Any;

class org::allbinary::input::automation::module::game::skill::GameSkill is java::lang::Object {
    has $.jf_gameSkillType is rw = Any;
    has $.jf_extra is rw = Any;
    has $.jf_time is rw = 0;
    has $.jf_vector is rw = Any;
    has $.jf_GAME_SKILL_LABEL is rw = Any;
    has $.jf_EXTRA_LABEL is rw = Any;
    has $.jf_TIME_LABEL is rw = Any;

    submethod TWEAK() { $jci_GameSkill or org::allbinary::input::automation::module::game::skill::GameSkill.jclinit; }

    method jclinit() {
        return if $jci_GameSkill;
        $jci_GameSkill = True;
        $jsf_GameSkill__hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
    }
    method jsget_hashMap() is rw { $jci_GameSkill or org::allbinary::input::automation::module::game::skill::GameSkill.jclinit; $jsf_GameSkill__hashMap }

    method initFields_GameSkill() {
        $!jf_GAME_SKILL_LABEL = 'GameSkill: ';
        $!jf_EXTRA_LABEL = 'Extra: ';
        $!jf_TIME_LABEL = 'Time: ';
        self;
    }
    method jinit_GameSkill_3($gameSkillType is copy, $extra is copy, $time is copy) {
        self.jinit_Object_0();
        self.initFields_GameSkill();
        self.setGameSkillType_1($gameSkillType);
        self.setExtra_1($extra);
        self.setTime_1($time);
        $!jf_vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $jsf_GameSkill__hashMap.put_2(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.getGameSkillType_0().getName_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($extra).toString_0(), self);
        self;
    }
    method getGameSkillType_0() {
        return $!jf_gameSkillType;
    }
    method setGameSkillType_1($gameSkillType is copy) {
        $!jf_gameSkillType = $gameSkillType;
    }
    method getExtra_0() {
        return $!jf_extra;
    }
    method setExtra_1($extra is copy) {
        $!jf_extra = $extra;
    }
    method getTime_0() {
        return $!jf_time;
    }
    method setTime_1($time is copy) {
        $!jf_time = $time;
    }
    method addProperty_1($gameSkillPropertyInterface is copy) {
        $!jf_vector.add_1($gameSkillPropertyInterface);
    }
    method getProperties_0() {
        return $!jf_vector;
    }
    method getInstance_2($gameSkillType is copy, $extra is copy) {
        $jci_GameSkill or org::allbinary::input::automation::module::game::skill::GameSkill.jclinit;
        return $jsf_GameSkill__hashMap.get_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($gameSkillType.getName_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($extra).toString_0());
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_GAME_SKILL_LABEL);
        $stringBuffer.append_1(self.getGameSkillType_0().toString_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_EXTRA_LABEL);
        $stringBuffer.append_1(self.getExtra_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_TIME_LABEL);
        $stringBuffer.appendlong_1(self.getTime_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::automation::module::game::skill::GameSkill', org::allbinary::input::automation::module::game::skill::GameSkill);

