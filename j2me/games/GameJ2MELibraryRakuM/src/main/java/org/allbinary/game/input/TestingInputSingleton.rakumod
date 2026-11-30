# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AllBinaryGameLayer;
need org::allbinary::game::input::GameInputInterface;
need org::allbinary::game::input::GameInputProcessor;
need org::allbinary::game::input::GameInputProcessor;
need org::allbinary::game::input::GameInputProcessor;
need org::allbinary::game::input::GameInputProcessor;
need org::allbinary::game::input::GameInputProcessor;
need org::allbinary::game::input::GameInputProcessor;
my $jci_TestingInputSingleton;
my $jsf_TestingInputSingleton__instance = Any;
my $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1;
my $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2;
my $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3;
my $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4;
my $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5;
my $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6;

class org::allbinary::game::input::TestingInputSingleton is org::allbinary::game::layer::AllBinaryGameLayer does org::allbinary::game::input::GameInputInterface {
    has $.jf_inputProcessorArray is rw = Any;
    has $.jf_testInputPaintable is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton or org::allbinary::game::input::TestingInputSingleton.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton;
        $jci_TestingInputSingleton = True;
        org::allbinary::game::layer::AllBinaryGameLayer.jclinit;
        $jsf_TestingInputSingleton__instance = JR.c('org::allbinary::game::input::TestingInputSingleton').new.jinit_TestingInputSingleton_0();
    }
    method jsget_instance() is rw { $jci_TestingInputSingleton or org::allbinary::game::input::TestingInputSingleton.jclinit; $jsf_TestingInputSingleton__instance }

    method initFields_TestingInputSingleton() {
        $!jf_inputProcessorArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        $!jf_testInputPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TestingInputSingleton or org::allbinary::game::input::TestingInputSingleton.jclinit;
        return $jsf_TestingInputSingleton__instance;
    }
    method jinit_TestingInputSingleton_0() {
        self.jinit_AllBinaryGameLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
        self.initFields_TestingInputSingleton();
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_inputProcessorArray);
        self;
    }
    method initInputProcessors_0() {
    }
    method initInputProcessorsForTestInput_1($aTestInputInterface is copy) {
        my $testInputInterface = $aTestInputInterface;
        $!jf_testInputPaintable = $testInputInterface;
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP] = JR.c('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1').new.jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1($testInputInterface);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN] = JR.c('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2').new.jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1($testInputInterface);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = JR.c('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3').new.jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1($testInputInterface);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = JR.c('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4').new.jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1($testInputInterface);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7] = JR.c('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5').new.jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1($testInputInterface);
        $!jf_inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9] = JR.c('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6').new.jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1($testInputInterface);
        JR.c('org::allbinary::game::input::GameInputProcessorUtil').init_1($!jf_inputProcessorArray);
    }
    method processInputList_2($allbinaryLayerManager is copy, $list is copy) {
        my $key = 0;
        my $gameKeyEvent = Any;
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameKeyEvent = ($list.jf_objectArray[$index]);
            $key = $gameKeyEvent.getKey_0();
            $!jf_inputProcessorArray[$key].processEvent_2($allbinaryLayerManager, JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE);
        }
        }
    }
    method processInput_1($allbinaryLayerManager is copy) {
        self.processInputList_2($allbinaryLayerManager, self.getGameKeyEventList_0());
        self.getGameKeyEventList_0().clear_0();
    }
    method paint_1($graphics is copy) {
        $!jf_testInputPaintable.paint_1($graphics);
    }
    method implmentsGameInputInterface_0() {
        return True;
    }
}

class org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 is org::allbinary::game::input::GameInputProcessor {
    has $.jf_testInputInterface is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 or org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1;
        $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1() {
        self;
    }
        method jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1($testInputInterface is copy) {
            self.jinit_GameInputProcessor_0();
            self.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1();
            $!jf_testInputInterface = $testInputInterface;
            self;
        }
        method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
            $!jf_testInputInterface.up_0();
        }
}

class org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 is org::allbinary::game::input::GameInputProcessor {
    has $.jf_testInputInterface is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 or org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2;
        $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2() {
        self;
    }
        method jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1($testInputInterface is copy) {
            self.jinit_GameInputProcessor_0();
            self.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2();
            $!jf_testInputInterface = $testInputInterface;
            self;
        }
        method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
            $!jf_testInputInterface.down_0();
        }
}

class org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 is org::allbinary::game::input::GameInputProcessor {
    has $.jf_testInputInterface is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 or org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3;
        $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3() {
        self;
    }
        method jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1($testInputInterface is copy) {
            self.jinit_GameInputProcessor_0();
            self.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3();
            $!jf_testInputInterface = $testInputInterface;
            self;
        }
        method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
            $!jf_testInputInterface.left_0();
        }
}

class org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 is org::allbinary::game::input::GameInputProcessor {
    has $.jf_testInputInterface is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 or org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4;
        $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4() {
        self;
    }
        method jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1($testInputInterface is copy) {
            self.jinit_GameInputProcessor_0();
            self.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4();
            $!jf_testInputInterface = $testInputInterface;
            self;
        }
        method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
            $!jf_testInputInterface.right_0();
        }
}

class org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 is org::allbinary::game::input::GameInputProcessor {
    has $.jf_testInputInterface is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 or org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5;
        $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5() {
        self;
    }
        method jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1($testInputInterface is copy) {
            self.jinit_GameInputProcessor_0();
            self.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5();
            $!jf_testInputInterface = $testInputInterface;
            self;
        }
        method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
            $!jf_testInputInterface.strafeLeft_0();
        }
}

class org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 is org::allbinary::game::input::GameInputProcessor {
    has $.jf_testInputInterface is rw = Any;

    submethod TWEAK() { $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 or org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6.jclinit; }

    method jclinit() {
        return if $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6;
        $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6() {
        self;
    }
        method jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1($testInputInterface is copy) {
            self.jinit_GameInputProcessor_0();
            self.initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6();
            $!jf_testInputInterface = $testInputInterface;
            self;
        }
        method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
            $!jf_testInputInterface.strafeRight_0();
        }
}


JR.register('org::allbinary::game::input::TestingInputSingleton', org::allbinary::game::input::TestingInputSingleton);
JR.register('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1', org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1);
JR.register('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2', org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2);
JR.register('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3', org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3);
JR.register('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4', org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4);
JR.register('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5', org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5);
JR.register('org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6', org::allbinary::game::input::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6);

