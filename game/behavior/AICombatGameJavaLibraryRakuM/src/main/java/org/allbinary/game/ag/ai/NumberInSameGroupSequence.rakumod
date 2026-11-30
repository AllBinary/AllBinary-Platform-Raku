# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_NumberInSameGroupSequence;

class org::allbinary::game::ag::ai::NumberInSameGroupSequence is java::lang::Object {
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE is rw = Any;
    has $.jf_NUMBER_ON_SAME_TEAM_SEQUENCE is rw = Any;

    submethod TWEAK() { $jci_NumberInSameGroupSequence or org::allbinary::game::ag::ai::NumberInSameGroupSequence.jclinit; }

    method jclinit() {
        return if $jci_NumberInSameGroupSequence;
        $jci_NumberInSameGroupSequence = True;
    }

    method initFields_NumberInSameGroupSequence() {
        self;
    }
    method getInstance_0() {
        $jci_NumberInSameGroupSequence or org::allbinary::game::ag::ai::NumberInSameGroupSequence.jclinit;
        return JR.c('org::allbinary::game::ag::ai::NumberInSameGroupSequence').new.jinit_NumberInSameGroupSequence_0();
    }
    method jinit_NumberInSameGroupSequence_0() {
        self.jinit_Object_0();
        self.initFields_NumberInSameGroupSequence();
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = $smallIntegerSingletonFactory.getAt_1(100);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = $smallIntegerSingletonFactory.getAt_1(101);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = $smallIntegerSingletonFactory.getAt_1(102);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = $smallIntegerSingletonFactory.getAt_1(103);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = $smallIntegerSingletonFactory.getAt_1(104);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = $smallIntegerSingletonFactory.getAt_1(105);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = $smallIntegerSingletonFactory.getAt_1(106);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = $smallIntegerSingletonFactory.getAt_1(107);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = $smallIntegerSingletonFactory.getAt_1(108);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = $smallIntegerSingletonFactory.getAt_1(109);
        $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE = [$!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, $!jf_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE,];
        self;
    }
}


JR.register('org::allbinary::game::ag::ai::NumberInSameGroupSequence', org::allbinary::game::ag::ai::NumberInSameGroupSequence);

