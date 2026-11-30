# Generated Code Do Not Modify
# package org.allbinary.game.identification
use v6.d;
need JR;
need java::lang::Object;
my $jci_CompositeGroup;

class org::allbinary::game::identification::CompositeGroup is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_groupInterface is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_CompositeGroup or org::allbinary::game::identification::CompositeGroup.jclinit; }

    method jclinit() {
        return if $jci_CompositeGroup;
        $jci_CompositeGroup = True;
    }

    method initFields_CompositeGroup() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_CompositeGroup_1($groupInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CompositeGroup();
        $!jf_groupInterface = $groupInterface;
        self;
    }
    method clear_0() {
        $!jf_list.clear_0();
    }
    method add_1($groupInterface is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $groupCommonFactory = JR.c('org::allbinary::game::identification::GroupCommonFactory').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($groupCommonFactory.jf_ADDING_LABEL);
        $stringBuffer.append_1($groupInterface.toString_0());
        $stringBuffer.append_1($groupCommonFactory.jf_TO_LABEL);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_groupInterface));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_ADD);
        $!jf_list.add_1($groupInterface);
    }
    method isInGroup_1($groupInterface is copy) {
        if ($!jf_list.contains_1($groupInterface)) {
            return True;
        } else {
            return False;
        }
    }
    method getGroup_0() {
        return $!jf_groupInterface;
    }
}


JR.register('org::allbinary::game::identification::CompositeGroup', org::allbinary::game::identification::CompositeGroup);

