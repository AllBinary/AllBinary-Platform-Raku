# Generated Code Do Not Modify
# package org.allbinary.game.identification
use v6.d;
need JR;
need java::lang::Object;
my $jci_GroupCommonFactory;
my $jsf_GroupCommonFactory__instance = Any;

class org::allbinary::game::identification::GroupCommonFactory is java::lang::Object {
    has $.jf_ID is rw = Any;
    has $.jf_GROUP_NAME_LABEL is rw = Any;
    has $.jf_ID_LABEL is rw = Any;
    has $.jf_ADDING_LABEL is rw = Any;
    has $.jf_TO_LABEL is rw = Any;

    submethod TWEAK() { $jci_GroupCommonFactory or org::allbinary::game::identification::GroupCommonFactory.jclinit; }

    method jclinit() {
        return if $jci_GroupCommonFactory;
        $jci_GroupCommonFactory = True;
        $jsf_GroupCommonFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GroupCommonFactory or org::allbinary::game::identification::GroupCommonFactory.jclinit; $jsf_GroupCommonFactory__instance }

    method initFields_GroupCommonFactory() {
        $!jf_ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(10);
        $!jf_GROUP_NAME_LABEL = 'Group Name: ';
        $!jf_ID_LABEL = ' Id: ';
        $!jf_ADDING_LABEL = 'Adding: ';
        $!jf_TO_LABEL = ' to: ';
        self;
    }

    method jinit_GroupCommonFactory_0() {
        self.jinit_Object_0();
        self.initFields_GroupCommonFactory();
        self;
    }
    method getInstance_0() {
        $jci_GroupCommonFactory or org::allbinary::game::identification::GroupCommonFactory.jclinit;
        if ((JR.same($jsf_GroupCommonFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GroupCommonFactory__instance = JR.c('org::allbinary::game::identification::GroupCommonFactory').new.jinit_GroupCommonFactory_0();
        }
        return $jsf_GroupCommonFactory__instance;
    }
}


JR.register('org::allbinary::game::identification::GroupCommonFactory', org::allbinary::game::identification::GroupCommonFactory);

