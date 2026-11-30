# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_BasicRandomAI;

class org::allbinary::game::ag::ai::tactical::BasicRandomAI is org::allbinary::game::ai::BasicAI {
    has $.jf_i_random is rw = 0;
    has $.jf_inputProbability is rw = Any;
    has $.jf_visitor is rw = Any;
    has $.jf_keyArray is rw = Any;
    has $.jf_myRandomFactory is rw = Any;

    submethod TWEAK() { $jci_BasicRandomAI or org::allbinary::game::ag::ai::tactical::BasicRandomAI.jclinit; }

    method jclinit() {
        return if $jci_BasicRandomAI;
        $jci_BasicRandomAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_BasicRandomAI() {
        $!jf_i_random = 0;
        $!jf_keyArray = [JR.c('javax::microedition::lcdui::Canvas').jsget_UP, JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT, JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1, JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7, JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9,];
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        self;
    }
    method jinit_BasicRandomAI_4($ownerLayerInterface is copy, $gameInput is copy, $inputProbability is copy, $visitor is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_BasicRandomAI();
        $!jf_inputProbability = $inputProbability;
        $!jf_visitor = $visitor;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        if ($!jf_inputProbability.getTimeDelayHelper_0().isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            $!jf_i_random = $!jf_myRandomFactory.getAbsoluteNextInt_1($!jf_inputProbability.getMax_0());
            my $repeat = False;
            my $repeatLikelyhoodIntegerArray = $!jf_inputProbability.getRepeatLikelyhoodIntegerArray_0();
            if (((self.getLastKey_0() != JR.i32(-1)) && ($repeatLikelyhoodIntegerArray[self.getLastKey_0()].intValue_0() >= $!jf_i_random))) {
                $repeat = True;
            }
            if ((!$repeat)) {
                my $likelyhoodIntegerArray = $!jf_inputProbability.getLikelyhoodIntegerArray_0();
                $!jf_i_random = $!jf_myRandomFactory.getAbsoluteNextInt_1($!jf_inputProbability.getMax_0());
                my $size = $!jf_keyArray.elems;
                my $likelyhoodIntegerKeyArray = Any;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $key = $!jf_keyArray[$index];
                    $likelyhoodIntegerKeyArray = $likelyhoodIntegerArray[$key];
                    if ((($likelyhoodIntegerArray.elems >= $key) && (($likelyhoodIntegerKeyArray[0]).defined))) {
                        if ((($!jf_i_random >= $likelyhoodIntegerKeyArray[0].intValue_0()) && ($!jf_i_random < $likelyhoodIntegerKeyArray[1].intValue_0()))) {
                            self.setLastKey_1($key);
                            last;
                        }
                    }
                }
                }
            }
            $!jf_visitor.visit_1(self);
        }
    }
}


JR.register('org::allbinary::game::ag::ai::tactical::BasicRandomAI', org::allbinary::game::ag::ai::tactical::BasicRandomAI);

