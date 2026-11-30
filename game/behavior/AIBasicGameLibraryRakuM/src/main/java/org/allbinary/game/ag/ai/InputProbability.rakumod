# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputProbability;
my $jsf_InputProbability__INPUT_PROBABILITY = Any;

class org::allbinary::game::ag::ai::InputProbability is java::lang::Object {
    has $.jf_likelyhoodIntegerArray is rw = Any;
    has $.jf_repeatLikelyhoodIntegerArray is rw = Any;
    has $.jf_max is rw = 0;
    has $.jf_timeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_InputProbability or org::allbinary::game::ag::ai::InputProbability.jclinit; }

    method jclinit() {
        return if $jci_InputProbability;
        $jci_InputProbability = True;
        $jsf_InputProbability__INPUT_PROBABILITY = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
    }
    method jsget_INPUT_PROBABILITY() is rw { $jci_InputProbability or org::allbinary::game::ag::ai::InputProbability.jclinit; $jsf_InputProbability__INPUT_PROBABILITY }

    method initFields_InputProbability() {
        self;
    }
    method jinit_InputProbability_4($likelyhoodIntegerArray is copy, $repeatLikelyhoodIntegerArray is copy, $max is copy, $timeDelayHelper is copy) {
        self.jinit_Object_0();
        self.initFields_InputProbability();
        $!jf_likelyhoodIntegerArray = $likelyhoodIntegerArray;
        $!jf_repeatLikelyhoodIntegerArray = $repeatLikelyhoodIntegerArray;
        $!jf_max = $max;
        $!jf_timeDelayHelper = $timeDelayHelper;
        self;
    }
    method getLikelyhoodIntegerArray_0() {
        return $!jf_likelyhoodIntegerArray;
    }
    method getRepeatLikelyhoodIntegerArray_0() {
        return $!jf_repeatLikelyhoodIntegerArray;
    }
    method getMax_0() {
        return $!jf_max;
    }
    method getTimeDelayHelper_0() {
        return $!jf_timeDelayHelper;
    }
    method toHashtable_0() {
        my $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $hashtable.put_2($jsf_InputProbability__INPUT_PROBABILITY, self);
        return $hashtable;
    }
}


JR.register('org::allbinary::game::ag::ai::InputProbability', org::allbinary::game::ag::ai::InputProbability);

