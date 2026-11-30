# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput;
need org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputInterface;
my $jci_MouseActionScriptInput;
my $jsf_MouseActionScriptInput__NAME = 'Mouse';

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput is org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput does org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_point is rw = Any;
    has $.jf_buttons is rw = 0;
    has $.jf_mouseActionScriptInputJPanel is rw = Any;

    submethod TWEAK() { $jci_MouseActionScriptInput or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput.jclinit; }

    method jclinit() {
        return if $jci_MouseActionScriptInput;
        $jci_MouseActionScriptInput = True;
        org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput.jclinit;
    }
    method jsget_NAME() is rw { $jci_MouseActionScriptInput or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput.jclinit; $jsf_MouseActionScriptInput__NAME }

    method initFields_MouseActionScriptInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_MouseActionScriptInput_1($node is copy) {
        self.jinit_BasicProfileActionScriptInput_2($jsf_MouseActionScriptInput__NAME, $node);
        self.initFields_MouseActionScriptInput();
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_point = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::Point').new.jinit_Point_0();
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNode).defined)) {
            my $nodeList = $actionNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $childNode = $nodeList.item_1($index);
                if (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_BUTTONS) == 0)) {
                    my $buttons = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setButtonClicks_1(JR.c('java::lang::Integer').valueOf_1($buttons).intValue_0());
                } elsif (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_MOVE) == 0)) {
                    my $mouseXNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_MOVE_X, $childNode.getChildNodes_0());
                    my $mouseXString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($mouseXNode);
                    my $mouseXInteger = JR.c('java::lang::Integer').valueOf_1($mouseXString);
                    my $mouseYNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_MOVE_Y, $childNode.getChildNodes_0());
                    my $mouseYString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($mouseYNode);
                    my $mouseYInteger = JR.c('java::lang::Integer').valueOf_1($mouseYString);
                    my $newPoint = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::Point').new.jinit_Point_2($mouseXInteger.intValue_0(), $mouseYInteger.intValue_0());
                    self.setPoint_1($newPoint);
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Input Unknown Node'));
                }
            }
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Input Node Null'));
        }
        self.setAllowsChildren_1(False);
        $!jf_mouseActionScriptInputJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel').new.jinit_MouseActionScriptInputJPanel_1(self);
        self;
    }
    method jinit_MouseActionScriptInput_0() {
        self.jinit_BasicProfileActionScriptInput_1($jsf_MouseActionScriptInput__NAME);
        self.initFields_MouseActionScriptInput();
        $!jf_point = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::Point').new.jinit_Point_0();
        self.setAllowsChildren_1(False);
        $!jf_mouseActionScriptInputJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel').new.jinit_MouseActionScriptInputJPanel_1(self);
        self;
    }
    method setPoint_1($point is copy) {
        $!jf_point = $point;
    }
    method getPoint_0() {
        return $!jf_point;
    }
    method getButtonClicks_0() {
        return $!jf_buttons;
    }
    method setButtonClicks_1($buttons is copy) {
        $!jf_buttons = $buttons;
    }
    method showDialog_0() {
        $!jf_mouseActionScriptInputJPanel.getMouseActionJDialog_0().setVisible_1(True);
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_BUTTONS, JR.c('java::lang::Integer').toString_1(self.getButtonClicks_0()));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput::toXmlNode_1($document);
        my $mouseNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_NAME, self.toHashMap_0());
        $node.appendChild_1($mouseNode);
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_MOVE_X, JR.c('java::lang::Integer').toString_1(self.getPoint_0().jf_x));
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_MOVE_Y, JR.c('java::lang::Integer').toString_1(self.getPoint_0().jf_y));
        $mouseNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData').jsget_MOVE, $hashMap));
        return $node;
    }
    method process_1($frame is copy) {
        JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor').process_1(self);
    }
    method log_0() {
        my $buttonStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $buttonStringBuffer.append_1('1: ');
        my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        if ((!JR.same((JR.bitop('BINARY_AND', self.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK)), 0))) {
            $buttonStringBuffer.append_1($booleanFactory.jf_TRUE_STRING);
        } else {
            $buttonStringBuffer.append_1($booleanFactory.jf_FALSE_STRING);
        }
        $buttonStringBuffer.append_1(' 2: ');
        if ((!JR.same((JR.bitop('BINARY_AND', self.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK)), 0))) {
            $buttonStringBuffer.append_1($booleanFactory.jf_TRUE_STRING);
        } else {
            $buttonStringBuffer.append_1($booleanFactory.jf_FALSE_STRING);
        }
        $buttonStringBuffer.append_1(' 3: ');
        if ((!JR.same((JR.bitop('BINARY_AND', self.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON3_MASK)), 0))) {
            $buttonStringBuffer.append_1($booleanFactory.jf_TRUE_STRING);
        } else {
            $buttonStringBuffer.append_1($booleanFactory.jf_FALSE_STRING);
        }
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s('Input Type: ') ~ JR.s(self.getInputRobotInterface_0().getName_0()))) ~ JR.s(' Point: '))) ~ JR.str(self.getPoint_0()))) ~ JR.s(' Buttons Clicked: '))) ~ JR.s($buttonStringBuffer.toString_0())), self, 'log');
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput', org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput);

