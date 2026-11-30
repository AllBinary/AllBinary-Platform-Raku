# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameCommandCanvas;
need org::allbinary::game::input::mapping::InputMappingInterface;
my $jci_GameInputMappingCanvas;
my $jsf_GameInputMappingCanvas__NAME = 'GameInputMappingCanvas';
my $jsf_GameInputMappingCanvas__DISPLAY = Any;
my $jsf_GameInputMappingCanvas__DEFAULT = Any;

class org::allbinary::game::displayable::canvas::GameInputMappingCanvas is org::allbinary::game::displayable::canvas::GameCommandCanvas does org::allbinary::game::input::mapping::InputMappingInterface {
    has $.jf_paintable is rw = Any;
    has $.jf_helpPaintable is rw = Any;
    has $.jf_colorFillPaintable is rw = Any;
    has $.jf_inputMapping is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_selectedGameKey is rw = Any;
    has $.jf_selectedInput is rw = Any;
    has $.jf_inputFactory is rw = Any;

    submethod TWEAK() { $jci_GameInputMappingCanvas or org::allbinary::game::displayable::canvas::GameInputMappingCanvas.jclinit; }

    method jclinit() {
        return if $jci_GameInputMappingCanvas;
        $jci_GameInputMappingCanvas = True;
        org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit;
        $jsf_GameInputMappingCanvas__DISPLAY = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Controls', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 2);
        $jsf_GameInputMappingCanvas__DEFAULT = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Default', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 2);
    }
    method jsget_NAME() is rw { $jci_GameInputMappingCanvas or org::allbinary::game::displayable::canvas::GameInputMappingCanvas.jclinit; $jsf_GameInputMappingCanvas__NAME }
    method jsget_DISPLAY() is rw { $jci_GameInputMappingCanvas or org::allbinary::game::displayable::canvas::GameInputMappingCanvas.jclinit; $jsf_GameInputMappingCanvas__DISPLAY }
    method jsget_DEFAULT() is rw { $jci_GameInputMappingCanvas or org::allbinary::game::displayable::canvas::GameInputMappingCanvas.jclinit; $jsf_GameInputMappingCanvas__DEFAULT }

    method initFields_GameInputMappingCanvas() {
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_NONE;
        $!jf_selectedGameKey = $!jf_NONE;
        $!jf_selectedInput = $!jf_NONE;
        $!jf_inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        self;
    }
    method jinit_GameInputMappingCanvas_4($abeClientInformation is copy, $commandListener is copy, $allBinaryGameLayerManager is copy, $helpPaintable is copy) {
        self.jinit_GameCommandCanvas_4($commandListener, $jsf_GameInputMappingCanvas__NAME, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0());
        self.initFields_GameInputMappingCanvas();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        if ((!($helpPaintable).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Help Paintable Exception'));
        }
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_helpPaintable = $helpPaintable;
        $!jf_inputMapping = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0();
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::ProcessPaintable').new.jinit_ProcessPaintable_0();
        $!jf_colorFillPaintable = JR.c('org::allbinary::game::paint::ColorFillPaintableFactory').getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), False);
        self;
    }
    method close_0() {
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::close_0();
        $!jf_paintable.process_0();
        $!jf_selectedGameKey = $!jf_NONE;
        $!jf_selectedInput = $!jf_NONE;
        self.update_0();
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.addCommand_1($jsf_GameInputMappingCanvas__DEFAULT);
        self.addCommand_1(JR.c('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas').jsget_DISPLAY);
        self.setCommandListener_1($cmdListener);
    }
    method keyPressed_1($keyCode is copy) {
        self.keyPressedByDevice_2($keyCode, 0);
    }
    method keyReleased_1($keyCode is copy) {
        self.keyReleasedByDevice_2($keyCode, 0);
    }
    method keyRepeated_1($keyCode is copy) {
        self.keyRepeatedByDevice_2($keyCode, 0);
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
        self.addGameKey_2($keyCode, False);
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::keyPressedByDevice_2($keyCode, 0);
    }
    method addGameKey_2($keyCode is copy, $repeated is copy) {
        {
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Raw Device Key Code: ').append_1(JR.c('java::lang::Integer').toHexString_1($keyCode)).toString_0(), self, self.jf_gameInputStrings.jf_ADD_KEY_EVENT);
            my $gameKey = self.jf_inputToGameKeyMapping.getInstanceForCanvas_2(self, $keyCode);
            my $input = $!jf_inputFactory.getInstanceById_1($keyCode);
            self.processInputMapping_2($gameKey, $input);
            CATCH { default {
                my $jcaughtN85290 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85290, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85290;
            self.jf_logUtil.put_4('Key Event Error', self, self.jf_gameInputStrings.jf_ADD_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN85290);
                }
            } }
        }
    }
    method processInputMapping_2($gameKey is copy, $input is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Start Passed GameKey: ');
        $stringBuffer.append_1(self.jf_stringUtil.toString_1($gameKey));
        $stringBuffer.append_1(' Input: ');
        $stringBuffer.append_1(self.jf_stringUtil.toString_1($input));
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_PROCESS);
        if ((!JR.same($!jf_selectedGameKey, $!jf_NONE))) {
            self.gameActionCrud_2($gameKey, $input);
        } else {
            self.setSelectedAction_1($gameKey);
        }
    }
    method setSelectedAction_1($gameKey is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Selected GameKey: ').append_1(self.jf_stringUtil.toString_1($gameKey)).toString_0(), self, 'setSelectedAction');
        $!jf_selectedGameKey = $gameKey;
        $!jf_selectedInput = $!jf_NONE;
        $!jf_helpPaintable.update_2($!jf_selectedGameKey, $!jf_selectedInput);
        self.jf_repaintBehavior.onChangeRepaint_1(self);
    }
    method gameActionCrud_2($gameKey is copy, $input is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Start GameKey: ');
        $stringBuffer.append_1(self.jf_stringUtil.toString_1($!jf_selectedGameKey));
        $stringBuffer.append_1(' Input: ');
        $stringBuffer.append_1(self.jf_stringUtil.toString_1($!jf_selectedInput));
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'gameActionCrud');
        if ((JR.same($!jf_selectedInput, $!jf_NONE))) {
            my $list = $!jf_inputMapping.getInputMapping_0().getMappedInput_1($!jf_selectedGameKey);
            my $isInputAlreadyMappedToSelectedAction = $list.contains_1($input);
            if ($isInputAlreadyMappedToSelectedAction) {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Already Mapped Input: ').append_1(self.jf_stringUtil.toString_1($input)).toString_0(), self, 'gameActionCrud');
                $!jf_selectedInput = $input;
                $!jf_helpPaintable.update_2($!jf_selectedGameKey, $!jf_selectedInput);
                self.jf_repaintBehavior.onChangeRepaint_1(self);
            } else {
                self.addNewMapping_2($gameKey, $input);
            }
        } elsif ($!jf_inputMapping.isDelete_1($input)) {
            self.deleteCurrentMapping_0();
        } else {
            self.setSelectedAction_1($gameKey);
        }
    }
    method addNewMapping_2($gameKey is copy, $input is copy) {
        my $METHOD_NAME = 'addNewMapping';
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $METHOD_NAME);
        my $isInputAlreadyMapped = $!jf_inputMapping.getInputMapping_0().isMapped_1($input);
        if (((!$isInputAlreadyMapped) && (!$!jf_inputMapping.isSystemInput_1($input)))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Add Key Mapping : GameKey: ');
            $stringBuffer.append_1(self.jf_stringUtil.toString_1($!jf_selectedGameKey));
            $stringBuffer.append_1(' Input: ');
            $stringBuffer.append_1(self.jf_stringUtil.toString_1($!jf_selectedInput));
            self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
            $!jf_inputMapping.getInputMapping_0().add_2($!jf_selectedGameKey, $input);
            $!jf_selectedInput = $input;
            self.update_0();
        } else {
            self.jf_logUtil.putF_3('Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to', self, $METHOD_NAME);
            self.setSelectedAction_1($gameKey);
        }
    }
    method deleteCurrentMapping_0() {
        my $METHOD_NAME = 'deleteCurrentMapping';
        my $list = $!jf_inputMapping.getInputMapping_0().getMappedInput_1($!jf_selectedGameKey);
        if (($list.size_0() > 1)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Start GameKey: ');
            $stringBuffer.append_1('Remove Key Mapping: GameKey: ');
            $stringBuffer.append_1(self.jf_stringUtil.toString_1($!jf_selectedGameKey));
            $stringBuffer.append_1(' Input: ');
            $stringBuffer.append_1(self.jf_stringUtil.toString_1($!jf_selectedInput));
            self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $METHOD_NAME);
            $!jf_inputMapping.getInputMapping_0().remove_2($!jf_selectedGameKey, $!jf_selectedInput);
            $!jf_selectedInput = $!jf_NONE;
            self.update_0();
        } else {
            self.jf_logUtil.putF_3('Can\'t Remove Last Key Mapping', self, $METHOD_NAME);
        }
    }
    method setDefault_0() {
        $!jf_inputMapping.setDefault_1($!jf_abeClientInformation);
        $!jf_helpPaintable.update_2($!jf_NONE, $!jf_NONE);
        self.jf_repaintBehavior.onChangeRepaint_1(self);
    }
    method update_0() {
        $!jf_inputMapping.update_1($!jf_abeClientInformation);
        $!jf_helpPaintable.update_2($!jf_selectedGameKey, $!jf_selectedInput);
        self.jf_repaintBehavior.onChangeRepaint_1(self);
    }
    method paint_1($graphics is copy) {
        $!jf_colorFillPaintable.paint_1($graphics);
        $!jf_helpPaintable.paint_1($graphics);
        $!jf_paintable.paint_1($graphics);
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::paint_1($graphics);
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', org::allbinary::game::displayable::canvas::GameInputMappingCanvas);

