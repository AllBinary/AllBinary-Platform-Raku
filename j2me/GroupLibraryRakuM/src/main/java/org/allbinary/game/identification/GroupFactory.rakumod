# Generated Code Do Not Modify
# package org.allbinary.game.identification
use v6.d;
need JR;
need java::lang::Object;
my $jci_GroupFactory;
my $jsf_GroupFactory__instance = Any;

class org::allbinary::game::identification::GroupFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_NULL_GROUP_ARRAY is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_index is rw = 0;

    submethod TWEAK() { $jci_GroupFactory or org::allbinary::game::identification::GroupFactory.jclinit; }

    method jclinit() {
        return if $jci_GroupFactory;
        $jci_GroupFactory = True;
        $jsf_GroupFactory__instance = JR.c('org::allbinary::game::identification::GroupFactory').new.jinit_GroupFactory_0();
    }
    method jsget_instance() is rw { $jci_GroupFactory or org::allbinary::game::identification::GroupFactory.jclinit; $jsf_GroupFactory__instance }

    method initFields_GroupFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_NULL_GROUP_ARRAY = JR.newArray(0, Any);
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_index = 0;
        self;
    }

    method jinit_GroupFactory_0() {
        self.jinit_Object_0();
        self.initFields_GroupFactory();
        self;
    }
    method getInstance_0() {
        $jci_GroupFactory or org::allbinary::game::identification::GroupFactory.jclinit;
        return $jsf_GroupFactory__instance;
    }
    method getNextGroup_0() {
        my $group = $!jf_list.jf_objectArray[$!jf_index];
        JR.inc('INT', $!jf_index, 1);
        return $group;
    }
    method getNextGroupByName_1($name is copy) {
        my $group = self.getNextGroup_0();
        $group.setName_1($name);
        return $group;
    }
    method init_2($groups is copy, $nameArray is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $TEAM = 'Team ';
        $!jf_list.clear_0();
        $!jf_index = 0;
        my $size = $!jf_list.size_0();
        my $name = Any;
        while (($size < $groups)) {
            $name = $stringUtil.jf_EMPTY_STRING;
            if (($size < $nameArray.elems)) {
                $name = $nameArray[$size];
            } else {
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $name = $stringMaker.append_1($TEAM).appendint_1($size).toString_0();
            }
            $!jf_list.add_1(JR.c('org::allbinary::game::identification::Group').new.jinit_Group_2($name, JR.i16((JR.i32($size + 3)))));
            JR.inc('INT', $size, 1);
        }
    }
}


JR.register('org::allbinary::game::identification::GroupFactory', org::allbinary::game::identification::GroupFactory);

