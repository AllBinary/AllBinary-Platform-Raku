# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::BasicMenuInputProcessor;
my $jci_DemoCanvasBasicStartInputProcessor;

class org::allbinary::game::displayable::canvas::DemoCanvasBasicStartInputProcessor is org::allbinary::game::displayable::canvas::BasicMenuInputProcessor {

    submethod TWEAK() { $jci_DemoCanvasBasicStartInputProcessor or org::allbinary::game::displayable::canvas::DemoCanvasBasicStartInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_DemoCanvasBasicStartInputProcessor;
        $jci_DemoCanvasBasicStartInputProcessor = True;
        org::allbinary::game::displayable::canvas::BasicMenuInputProcessor.jclinit;
    }

    method initFields_DemoCanvasBasicStartInputProcessor() {
        self;
    }
    method jinit_DemoCanvasBasicStartInputProcessor_2($gameKeyEventList is copy, $gameCanvas is copy) {
        self.jinit_BasicMenuInputProcessor_3($gameKeyEventList, JR.i32(-1), $gameCanvas);
        self.initFields_DemoCanvasBasicStartInputProcessor();
        self;
    }
    method processInputList_0() {
        my $list = self.getGameKeyEventList_0();
        my $size = $list.size_0();
        my $gameKeyEvent = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameKeyEvent = $list.jf_objectArray[$index];
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Start GameKey: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($gameKeyEvent)).toString_0(), self, JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0().jf_PROCESS_INPUT);
        }
        }
        self.getCanvas_0().getCustomCommandListener_0().commandAction_2(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_START_COMMAND, JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
        return $size;
    }
}


JR.register('org::allbinary::game::displayable::canvas::DemoCanvasBasicStartInputProcessor', org::allbinary::game::displayable::canvas::DemoCanvasBasicStartInputProcessor);

