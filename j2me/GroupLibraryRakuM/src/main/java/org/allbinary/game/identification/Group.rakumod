# Generated Code Do Not Modify
# package org.allbinary.game.identification
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::identification::GroupInterface;
my $jci_Group;

class org::allbinary::game::identification::Group is java::lang::Object does org::allbinary::game::identification::GroupInterface {
    has $.jf_name is rw = Any;
    has $.jf_teamId is rw = 0;
    has $.jf_string is rw = Any;

    submethod TWEAK() { $jci_Group or org::allbinary::game::identification::Group.jclinit; }

    method jclinit() {
        return if $jci_Group;
        $jci_Group = True;
    }

    method initFields_Group() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_string = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_Group_2($teamName is copy, $teamId is copy) {
        self.jinit_Object_0();
        self.initFields_Group();
        $!jf_teamId = $teamId;
        self.setName_1($teamName);
        self;
    }
    method getGroupName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
        my $groupCommonFactory = JR.c('org::allbinary::game::identification::GroupCommonFactory').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($groupCommonFactory.jf_GROUP_NAME_LABEL);
        $stringBuffer.append_1($!jf_name);
        $stringBuffer.append_1($groupCommonFactory.jf_ID_LABEL);
        $stringBuffer.appendshort_1($!jf_teamId);
        $!jf_string = $stringBuffer.toString_0();
    }
    method getGroupId_0() {
        return $!jf_teamId;
    }
    method toString_0() {
        return $!jf_string;
    }
}


JR.register('org::allbinary::game::identification::Group', org::allbinary::game::identification::Group);

