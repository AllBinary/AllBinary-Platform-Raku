# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput;
need org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputInterface;
my $jci_KeyboardActionScriptInput;
my $jsf_KeyboardActionScriptInput__NAME = 'Keyboard';

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput is org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput does org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_keyArray is rw = Any;
    has $.jf_keyboardActionScriptInputJPanel is rw = Any;
    has $.jf_press is rw = False;
    has $.jf_release is rw = False;
    has $.jf_delayBetweenKeys is rw = 0;

    submethod TWEAK() { $jci_KeyboardActionScriptInput or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInput;
        $jci_KeyboardActionScriptInput = True;
        org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput.jclinit;
    }
    method jsget_NAME() is rw { $jci_KeyboardActionScriptInput or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput.jclinit; $jsf_KeyboardActionScriptInput__NAME }

    method initFields_KeyboardActionScriptInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_keyArray = [JR.c('org::allbinary::input::KeySingletonFactory').getInstance_1(JR.c('java::awt::event::KeyEvent').jsget_VK_0),];
        self;
    }
    method jinit_KeyboardActionScriptInput_1($node is copy) {
        self.jinit_BasicProfileActionScriptInput_2($jsf_KeyboardActionScriptInput__NAME, $node);
        self.initFields_KeyboardActionScriptInput();
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNode).defined)) {
            my $nodeList = $actionNode.getChildNodes_0();
            my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $childNode = $nodeList.item_1($index);
                if ($childNode.getNodeName_0().startsWith_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_KEY)) {
                    my $keyString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    $vector.add_1(JR.c('java::lang::Integer').valueOf_1($keyString));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_DELAY_BETWEEN_KEYS) == 0)) {
                    my $time = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setDelayBetweenKeys_1(JR.c('java::lang::Integer').valueOf_1($time).intValue_0());
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_PRESS) == 0)) {
                    my $value = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setPress_1(JR.c('java::lang::Boolean').valueOf_1($value));
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_RELEASE) == 0)) {
                    my $value = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setRelease_1(JR.c('java::lang::Boolean').valueOf_1($value));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Input Unknown Node'));
                }
            }
            }
            self.setKeyArray_1($vector.toArrayType_1(JR.newArray($vector.size_0(), Any)));
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Input Node Null'));
        }
        self.setAllowsChildren_1(False);
        if (((!self.isPress_0()) && (!self.isRelease_0()))) {
            self.setNormal_0();
        }
        $!jf_keyboardActionScriptInputJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel').new.jinit_KeyboardActionScriptInputJPanel_1(self);
        self;
    }
    method jinit_KeyboardActionScriptInput_0() {
        self.jinit_BasicProfileActionScriptInput_1($jsf_KeyboardActionScriptInput__NAME);
        self.initFields_KeyboardActionScriptInput();
        if (((!self.isPress_0()) && (!self.isRelease_0()))) {
            self.setNormal_0();
        }
        self.setAllowsChildren_1(False);
        self.setTime_1(120);
        $!jf_keyboardActionScriptInputJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel').new.jinit_KeyboardActionScriptInputJPanel_1(self);
        self;
    }
    method getDelayBetweenKeys_0() {
        return $!jf_delayBetweenKeys;
    }
    method setDelayBetweenKeys_1($delayBetweenKeys is copy) {
        $!jf_delayBetweenKeys = $delayBetweenKeys;
    }
    method isPress_0() {
        return $!jf_press;
    }
    method setPress_1($press is copy) {
        $!jf_press = $press;
    }
    method isRelease_0() {
        return $!jf_release;
    }
    method setRelease_1($release is copy) {
        $!jf_release = $release;
    }
    method isNormal_0() {
        return (self.isRelease_0() && self.isPress_0());
    }
    method setNormal_0() {
        self.setPress_1(True);
        self.setRelease_1(True);
    }
    method getKeyArray_0() {
        return $!jf_keyArray;
    }
    method setKeyArray_1($keyArray is copy) {
        if ((($keyArray).defined)) {
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.str($keyArray.elems)), self, 'setKeyArray');
        }
        $!jf_keyArray = $keyArray;
    }
    method showDialog_0() {
        $!jf_keyboardActionScriptInputJPanel.getKeyActionJDialog_0().setVisible_1(True);
    }
    method getText_0() {
        return self.getText_1(self.getKeyArray_0());
    }
    method setText_1($text is copy) {
        $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.s($text)), self, 'setText');
        my $integerArray = self.integerArrayValue_1($text);
        self.setKeyArray_1($integerArray);
    }
    method getText_1($integerArray is copy) {
        $jci_KeyboardActionScriptInput or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput.jclinit;
        my $index = 0;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        while (($index < $integerArray.elems)) {
            my $nextInteger = $integerArray[$index];
            if (JR.c('org::allbinary::input::KeyUtil').isNormallyDisplayed_1($nextInteger)) {
                $stringBuffer.append_1(JR.c('java::awt::event::KeyEvent').getKeyText_1($nextInteger));
            } else {
                $stringBuffer.append_1((JR.s((JR.s('&#') ~ JR.str($nextInteger))) ~ JR.s(';')));
            }
            JR.inc('INT', $index, 1);
        }
        return $stringBuffer.toString_0();
    }
    method integerArrayValue_1($text is copy) {
        $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.s($text)), self, 'integerArrayValue');
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $index = 0;
        while (($index < $text.length_0())) {
            my $aChar = $text.charAt_1($index);
            if (($aChar == 38)) {
                if (($text.charAt_1(JR.i32($index + 1)) == 35)) {
                    my $endIndex = $text.indexOf_2(59, JR.i32($index + 1));
                    if (($endIndex != JR.i32(-1))) {
                        my $nextCharString = $text.substring_2(JR.i32($index + 2), $endIndex);
                        $!jf_logUtil.putF_3((JR.s((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT) ~ JR.s(' Char String: '))) ~ JR.s($nextCharString)), self, 'integerArrayValue');
                        $vector.add_1(JR.c('java::lang::Integer').valueOf_1($nextCharString.substring_2($index, $nextCharString.length_0())));
                        $index = JR.i32(JR.i32($index + $nextCharString.length_0()) + 3);
                        next;
                    }
                }
            }
            $vector.add_1(JR.c('org::allbinary::input::KeySingletonFactory').getHashtable_0().get_1(JR.c('java::lang::String').valueOf_1($aChar)));
            JR.inc('INT', $index, 1);
        }
        my $integerArray = $vector.toArrayType_1(JR.newArray($vector.size_0(), Any));
        return $integerArray;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        {
            my $index = 0;
            loop (; ($index < self.getKeyArray_0().elems); JR.inc('INT', $index, 1)) {
            $hashMap.put_2((JR.s(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_KEY) ~ JR.str($index)), JR.c('java::lang::Integer').toString_1(self.getKeyArray_0()[$index]));
        }
        }
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_DELAY_BETWEEN_KEYS, JR.c('java::lang::Integer').toString_1(self.getDelayBetweenKeys_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_PRESS, JR.c('java::lang::Boolean').toString_1(self.isPress_0()));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_RELEASE, JR.c('java::lang::Boolean').toString_1(self.isRelease_0()));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput::toXmlNode_1($document);
        $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData').jsget_NAME, self.toHashMap_0()));
        return $node;
    }
    method process_1($frame is copy) {
        JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor').process_1(self);
    }
    method log_0() {
        $!jf_logUtil.putF_3(self.toString_0(), self, 'log');
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput::toString_0());
        $stringBuffer.append_1(' Text: ');
        $stringBuffer.append_1(self.getText_0());
        $stringBuffer.append_1(' isPress: ');
        $stringBuffer.appendboolean_1(self.isPress_0());
        $stringBuffer.append_1(' isRelease: ');
        $stringBuffer.appendboolean_1(self.isRelease_0());
        $stringBuffer.append_1(' Between Key Delay: ');
        $stringBuffer.appendint_1(self.getDelayBetweenKeys_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput);

