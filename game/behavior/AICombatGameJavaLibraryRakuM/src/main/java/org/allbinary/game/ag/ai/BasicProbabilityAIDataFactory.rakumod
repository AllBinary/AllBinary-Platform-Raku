# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicProbabilityAIDataFactory;

class org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory is java::lang::Object {

    submethod TWEAK() { $jci_BasicProbabilityAIDataFactory or org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicProbabilityAIDataFactory;
        $jci_BasicProbabilityAIDataFactory = True;
    }

    method initFields_BasicProbabilityAIDataFactory() {
        self;
    }

    method jinit_BasicProbabilityAIDataFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicProbabilityAIDataFactory();
        self;
    }
    method getInstance_0() {
        my $likelyhoodIntegerArray = JR.newArray2(JR.i32(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9 + 1), 2, Any);
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP][0] = $smallIntegerSingletonFactory.getAt_1(0);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP][1] = $smallIntegerSingletonFactory.getAt_1(10);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN][0] = $smallIntegerSingletonFactory.getAt_1(10);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN][1] = $smallIntegerSingletonFactory.getAt_1(14);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT][0] = $smallIntegerSingletonFactory.getAt_1(14);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT][1] = $smallIntegerSingletonFactory.getAt_1(18);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT][0] = $smallIntegerSingletonFactory.getAt_1(18);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT][1] = $smallIntegerSingletonFactory.getAt_1(22);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7][0] = $smallIntegerSingletonFactory.getAt_1(22);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7][1] = $smallIntegerSingletonFactory.getAt_1(26);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9][0] = $smallIntegerSingletonFactory.getAt_1(26);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9][1] = $smallIntegerSingletonFactory.getAt_1(30);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1][0] = $smallIntegerSingletonFactory.getAt_1(30);
        $likelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1][1] = $smallIntegerSingletonFactory.getAt_1(40);
        my $repeatLikelyhoodIntegerArray = JR.newArray(JR.i32(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9 + 1), Any);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP] = $smallIntegerSingletonFactory.getAt_1(0);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN] = $smallIntegerSingletonFactory.getAt_1(0);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = $smallIntegerSingletonFactory.getAt_1(0);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = $smallIntegerSingletonFactory.getAt_1(0);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7] = $smallIntegerSingletonFactory.getAt_1(0);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9] = $smallIntegerSingletonFactory.getAt_1(0);
        $repeatLikelyhoodIntegerArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1] = $smallIntegerSingletonFactory.getAt_1(10);
        my $inputProbability = JR.c('org::allbinary::game::ag::ai::InputProbability').new.jinit_InputProbability_4($likelyhoodIntegerArray, $repeatLikelyhoodIntegerArray, 42, JR.c('org::allbinary::time::NoTimeDelayHelper').jsget_SINGLETON);
        return $inputProbability.toHashtable_0();
    }
}


JR.register('org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory', org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory);

