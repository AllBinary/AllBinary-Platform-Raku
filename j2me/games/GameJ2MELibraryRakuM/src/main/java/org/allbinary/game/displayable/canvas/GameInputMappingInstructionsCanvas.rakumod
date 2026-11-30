# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameCommandCanvas;
my $jci_GameInputMappingInstructionsCanvas;
my $jsf_GameInputMappingInstructionsCanvas__DISPLAY = Any;
my $jsf_GameInputMappingInstructionsCanvas__CLOSE = Any;
my $jsf_GameInputMappingInstructionsCanvas__NAME = 'GameInputMappingInstructionsCanvas';

class org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas is org::allbinary::game::displayable::canvas::GameCommandCanvas {
    has $.jf_drawStringUtil is rw = Any;
    has $.jf_TITLE is rw = Any;
    has $.jf_instructions is rw = Any;
    has $.jf_colorFillPaintable is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_GameInputMappingInstructionsCanvas or org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas.jclinit; }

    method jclinit() {
        return if $jci_GameInputMappingInstructionsCanvas;
        $jci_GameInputMappingInstructionsCanvas = True;
        org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit;
        $jsf_GameInputMappingInstructionsCanvas__DISPLAY = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Help', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $jsf_GameInputMappingInstructionsCanvas__CLOSE = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Close', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
    }
    method jsget_DISPLAY() is rw { $jci_GameInputMappingInstructionsCanvas or org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas.jclinit; $jsf_GameInputMappingInstructionsCanvas__DISPLAY }
    method jsget_CLOSE() is rw { $jci_GameInputMappingInstructionsCanvas or org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas.jclinit; $jsf_GameInputMappingInstructionsCanvas__CLOSE }
    method jsget_NAME() is rw { $jci_GameInputMappingInstructionsCanvas or org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas.jclinit; $jsf_GameInputMappingInstructionsCanvas__NAME }

    method initFields_GameInputMappingInstructionsCanvas() {
        $!jf_drawStringUtil = JR.c('org::allbinary::graphics::draw::DrawStringUtil').getInstance_0();
        $!jf_TITLE = 'Input Instructions';
        $!jf_instructions = ['Add Input Mapping:', '1. Select the desired action by generating a currently defined input for a given action.', '(Example: Press the \'1\' key to select the Fire action)', '2. Make the newly desired input for the selected action.', '(Example: Press \'f\' to add it to the selected action)', 'Note: If the input is already mapped to another action then it will not be added. You', 'will need to deleted from the other action before adding it to another.', 'Warning: Not all keys map for a given platform and show as Unknown.', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, 'Remove Input Mapping:', '1. Select the desired action by generating a currently defined input for a given action.', '(Example: Press the key \'1\' to select the Fire action)', '2. Select a mapped input for the selected action.', '(Example: Press the key \'1\' to select the \'1\' key input for the selected Fire action)', '3. Press the Delete Key.',];
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_GameInputMappingInstructionsCanvas_2($commandListener is copy, $allBinaryGameLayerManager is copy) {
        self.jinit_GameCommandCanvas_4($commandListener, $jsf_GameInputMappingInstructionsCanvas__NAME, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0());
        self.initFields_GameInputMappingInstructionsCanvas();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_colorFillPaintable = JR.c('org::allbinary::game::paint::ColorFillPaintableFactory').getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), False);
        self;
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommand_1($jsf_GameInputMappingInstructionsCanvas__CLOSE);
        self.setCommandListener_1($cmdListener);
    }
    method paint_1($graphics is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        $!jf_colorFillPaintable.paint_1($graphics);
        my $halfWidth = self.jf_displayInfo.getLastHalfWidth_0();
        my $beginWidth = (JR.shr($graphics.getFont_0().stringWidth_1($!jf_TITLE), 1));
        $graphics.setColor_1(self.jf_foregroundColor);
        $graphics.drawString_4($!jf_TITLE, JR.i32($halfWidth - $beginWidth), self.jf_fontHeight, $!jf_anchor);
        $!jf_drawStringUtil.drawCenterStrings_6($graphics, $!jf_instructions, self.jf_displayInfo.getLastWidth_0(), self.jf_fontHeight, $halfWidth, JR.arith('MULTIPLY', 3, self.jf_fontHeight));
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::paint_1($graphics);
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas', org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas);

