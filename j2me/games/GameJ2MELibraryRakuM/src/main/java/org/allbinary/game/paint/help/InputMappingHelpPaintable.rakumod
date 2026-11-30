# Generated Code Do Not Modify
# package org.allbinary.game.paint.help
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::paint::help::HelpPaintable;
my $jci_InputMappingHelpPaintable;
my $jsf_InputMappingHelpPaintable__AND = ' and ';
my $jsf_InputMappingHelpPaintable__SEP = ', ';
my $jsf_InputMappingHelpPaintable__MORE_THAN_TWO_IN_LIST_AND = ', and ';

class org::allbinary::game::paint::help::InputMappingHelpPaintable is org::allbinary::game::paint::help::HelpPaintable {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_gameInputMappingArray is rw = Any;
    has $.jf_keyMappingArray is rw = Any;
    has $.jf_actionBasicColor is rw = Any;
    has $.jf_inputBasicColorArray is rw = Any;
    has $.jf_selectedBasicColor is rw = Any;
    has $.jf_updateMyFontProperties is rw = Any;

    submethod TWEAK() { $jci_InputMappingHelpPaintable or org::allbinary::game::paint::help::InputMappingHelpPaintable.jclinit; }

    method jclinit() {
        return if $jci_InputMappingHelpPaintable;
        $jci_InputMappingHelpPaintable = True;
        org::allbinary::game::paint::help::HelpPaintable.jclinit;
    }
    method jsget_AND() is rw { $jci_InputMappingHelpPaintable or org::allbinary::game::paint::help::InputMappingHelpPaintable.jclinit; $jsf_InputMappingHelpPaintable__AND }
    method jsget_SEP() is rw { $jci_InputMappingHelpPaintable or org::allbinary::game::paint::help::InputMappingHelpPaintable.jclinit; $jsf_InputMappingHelpPaintable__SEP }
    method jsget_MORE_THAN_TWO_IN_LIST_AND() is rw { $jci_InputMappingHelpPaintable or org::allbinary::game::paint::help::InputMappingHelpPaintable.jclinit; $jsf_InputMappingHelpPaintable__MORE_THAN_TWO_IN_LIST_AND }

    method initFields_InputMappingHelpPaintable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_NONE;
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_keyMappingArray = JR.newArray(0, Any);
        $!jf_actionBasicColor = JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ZERO_ARRAY;
        $!jf_inputBasicColorArray = JR.newArray2(0, 0, Any);
        $!jf_updateMyFontProperties = JR.c('org::allbinary::game::paint::help::UpdateMyFontProperties').new.jinit_UpdateMyFontProperties_0();
        self;
    }
    method jinit_InputMappingHelpPaintable_3($gameInputMappingArray is copy, $backgroundBasicColor is copy, $basicColor is copy) {
        self.jinit_HelpPaintable_3('Input Mapping', $backgroundBasicColor, $basicColor);
        self.initFields_InputMappingHelpPaintable();
        $!jf_gameInputMappingArray = $gameInputMappingArray;
        self.update_2($!jf_NONE, $!jf_NONE);
        if (((JR.same($backgroundBasicColor, $!jf_basicColorFactory.jf_WHITE)) || (JR.same($basicColor, $!jf_basicColorFactory.jf_WHITE)))) {
            $!jf_selectedBasicColor = $!jf_basicColorFactory.jf_RED;
        } else {
            $!jf_selectedBasicColor = $!jf_basicColorFactory.jf_WHITE;
        }
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        my $updateMyFontProperties = JR.c('org::allbinary::game::paint::help::UpdateMyFontProperties').new.jinit_UpdateMyFontProperties_0();
        $updateMyFontProperties.jf_charHeight = $font.getHeight_0();
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $inputInfo = self.jf_inputInfo;
        my $size = $inputInfo.elems;
        $updateMyFontProperties.jf_actionStringArray = JR.newArray($size, Any);
        $updateMyFontProperties.jf_keymappingBeginWidthArray = JR.newArray($size, 0);
        $updateMyFontProperties.jf_actionStringDeltaXArray = JR.newArray($size, 0);
        $updateMyFontProperties.jf_inputDeltaXArray = JR.newArray2($size, 0, 0);
        $updateMyFontProperties.jf_sepArray = JR.newArray2($size, 0, Any);
        $updateMyFontProperties.jf_sepWidthArray = JR.newArray2($size, 0, 0);
        my $list = Any;
        my $keyMappings = Any;
        my $actionString = Any;
        my $input = Any;
        my $size2 = 0;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $list = $!jf_keyMappingArray[$index];
            $keyMappings = self.get_1($list);
            $stringMaker.delete_2(0, $stringMaker.length_0());
            $actionString = $stringMaker.append_1($inputInfo[$index]).append_1($!jf_commonSeps.jf_COLON).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_commonSeps.jf_SPACE).toString_0();
            $updateMyFontProperties.jf_actionStringArray[$index] = $actionString;
            $stringMaker.delete_2(0, $stringMaker.length_0());
            $updateMyFontProperties.jf_keymappingBeginWidthArray[$index] = (JR.shr($font.stringWidth_1($stringMaker.append_1($updateMyFontProperties.jf_actionStringArray[$index]).append_1($keyMappings).toString_0()), 1));
            $updateMyFontProperties.jf_actionStringDeltaXArray[$index] = $font.stringWidth_1($actionString);
            $size2 = $list.size_0();
            $updateMyFontProperties.jf_inputDeltaXArray[$index] = JR.newArray($size2, 0);
            $updateMyFontProperties.jf_sepArray[$index] = JR.newArray($size2, Any);
            $updateMyFontProperties.jf_sepWidthArray[$index] = JR.newArray($size2, 0);
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                $input = $list.jf_objectArray[$index2];
                $updateMyFontProperties.jf_inputDeltaXArray[$index][$index2] = $font.stringWidth_1($input.getName_0());
                $updateMyFontProperties.jf_sepArray[$index][$index2] = $!jf_EMPTY_STRING;
                if ((JR.i32($index2 + 1) < $list.size_0())) {
                    if (($list.size_0() == 2)) {
                        $updateMyFontProperties.jf_sepArray[$index][$index2] = $jsf_InputMappingHelpPaintable__AND;
                    } else {
                        if ((JR.i32($index2 + 2) == $list.size_0())) {
                            $updateMyFontProperties.jf_sepArray[$index][$index2] = $jsf_InputMappingHelpPaintable__MORE_THAN_TWO_IN_LIST_AND;
                        } else {
                            $updateMyFontProperties.jf_sepArray[$index][$index2] = $jsf_InputMappingHelpPaintable__SEP;
                        }
                    }
                }
                if ((!JR.same($updateMyFontProperties.jf_sepArray[$index][$index2], $!jf_EMPTY_STRING))) {
                    $updateMyFontProperties.jf_sepWidthArray[$index][$index2] = $font.stringWidth_1($updateMyFontProperties.jf_sepArray[$index][$index2]);
                }
            }
            }
        }
        }
        $!jf_updateMyFontProperties = $updateMyFontProperties;
        self.org::allbinary::game::paint::help::HelpPaintable::updateMeasurement_1($graphics);
    }
    method update_2($selectedGameKey is copy, $selectedInput is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_logUtil.putF_3($stringMaker.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1('selected GameKey: ').append_1($!jf_stringUtil.toString_1($selectedGameKey)).append_1(' Input: ').append_1($!jf_stringUtil.toString_1($selectedInput)).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
        my $gameKeyMapping = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0();
        my $size = $!jf_gameInputMappingArray.elems;
        my $keyInfo = JR.newArray($size, Any);
        my $keyMappingArray = JR.newArray($size, Any);
        my $actionBasicColor = JR.newArray($size, Any);
        my $inputBasicColorArray = JR.newArray($size, Any);
        my $gameInputMapping = Any;
        my $gameKey = Any;
        my $list = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameInputMapping = $!jf_gameInputMappingArray[$index];
            $gameKey = $gameInputMapping.getGameKey_0();
            $list = $gameKeyMapping.getInputMapping_0().getMappedInput_1($gameKey);
            my $size2 = $list.size_0();
            $inputBasicColorArray[$index] = JR.newArray($size2, Any);
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                $inputBasicColorArray[$index][$index2] = self.jf_basicColor;
            }
            }
            if ((JR.same($gameKey, $selectedGameKey))) {
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $!jf_logUtil.putF_3($stringMaker.append_1('Found: selected GameKey: ').append_1($!jf_stringUtil.toString_1($selectedGameKey)).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                $actionBasicColor[$index] = $!jf_selectedBasicColor;
                my $indexOfSelectedInput = $list.indexOf_1($selectedInput);
                if (($indexOfSelectedInput >= 0)) {
                    $stringMaker.delete_2(0, $stringMaker.length_0());
                    $!jf_logUtil.putF_3($stringMaker.append_1('Found: selected Input: ').append_1($!jf_stringUtil.toString_1($selectedInput)).toString_0(), self, $!jf_commonStrings.jf_UPDATE);
                    $inputBasicColorArray[$index][$indexOfSelectedInput] = $!jf_selectedBasicColor;
                }
            } else {
                $actionBasicColor[$index] = self.jf_basicColor;
            }
            $keyInfo[$index] = $gameInputMapping.getName_0();
            $keyMappingArray[$index] = $list;
        }
        }
        $!jf_keyMappingArray = $keyMappingArray;
        $!jf_actionBasicColor = $actionBasicColor;
        $!jf_inputBasicColorArray = $inputBasicColorArray;
        self.org::allbinary::game::paint::help::HelpPaintable::setInputInfoP_1($keyInfo);
        self.jf_myFontProcessor = self.jf_updateMyFontProcessor;
    }
    method get_1($keyList is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $key = Any;
        my $size = $keyList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $key = $keyList.jf_objectArray[$index];
            $stringBuffer.append_1($key.getName_0());
            if ((JR.i32($index + 1) < $keyList.size_0())) {
                if (($keyList.size_0() == 2)) {
                    $stringBuffer.append_1($jsf_InputMappingHelpPaintable__AND);
                } else {
                    if ((JR.i32($index + 2) == $keyList.size_0())) {
                        $stringBuffer.append_1($jsf_InputMappingHelpPaintable__MORE_THAN_TWO_IN_LIST_AND);
                    } else {
                        $stringBuffer.append_1($jsf_InputMappingHelpPaintable__SEP);
                    }
                }
            }
        }
        }
        return $stringBuffer.toString_0();
    }
    method paint_1($graphics is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        my $halfWidth = self.jf_displayInfo.getLastHalfWidth_0();
        $graphics.setColor_1(self.jf_basicColor.intValue_0());
        $graphics.drawString_4(self.jf_title, JR.arith('MINUS', $halfWidth, self.jf_titleBeginWidth), $!jf_updateMyFontProperties.jf_charHeight, self.jf_anchor);
        my $inputInfo = self.jf_inputInfo;
        my $size = $inputInfo.elems;
        my $y = 0;
        my $deltaX = 0;
        my $size2 = 0;
        my $actionString = Any;
        my $input = Any;
        my $list = Any;
        my $sep = Any;
        my $beginWidth = 0;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $y = JR.i32((JR.i32($index + 3)) * $!jf_updateMyFontProperties.jf_charHeight);
            $deltaX = 0;
            $list = $!jf_keyMappingArray[$index];
            $size2 = $list.size_0();
            $beginWidth = $!jf_updateMyFontProperties.jf_keymappingBeginWidthArray[$index];
            $graphics.setColor_1($!jf_actionBasicColor[$index].intValue_0());
            $actionString = $!jf_updateMyFontProperties.jf_actionStringArray[$index];
            $graphics.drawString_4($actionString, JR.i32(JR.i32($halfWidth - $beginWidth) + $deltaX), $y, self.jf_anchor);
            $deltaX = JR.i32($deltaX + $!jf_updateMyFontProperties.jf_actionStringDeltaXArray[$index]);
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                $input = $list.jf_objectArray[$index2];
                $graphics.setColor_1($!jf_inputBasicColorArray[$index][$index2].intValue_0());
                $graphics.drawString_4($input.getName_0(), JR.i32(JR.i32($halfWidth - $beginWidth) + $deltaX), $y, self.jf_anchor);
                $deltaX = JR.i32($deltaX + $!jf_updateMyFontProperties.jf_inputDeltaXArray[$index][$index2]);
                $sep = $!jf_updateMyFontProperties.jf_sepArray[$index][$index2];
                $graphics.setColor_1(self.jf_basicColor.intValue_0());
                $graphics.drawString_4($sep, JR.i32(JR.i32($halfWidth - $beginWidth) + $deltaX), $y, self.jf_anchor);
                $deltaX = JR.i32($deltaX + $!jf_updateMyFontProperties.jf_sepWidthArray[$index][$index2]);
            }
            }
        }
        }
    }
}


JR.register('org::allbinary::game::paint::help::InputMappingHelpPaintable', org::allbinary::game::paint::help::InputMappingHelpPaintable);

