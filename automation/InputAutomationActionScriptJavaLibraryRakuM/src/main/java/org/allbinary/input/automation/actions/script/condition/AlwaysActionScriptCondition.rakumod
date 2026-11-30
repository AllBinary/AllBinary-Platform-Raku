# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition;
need org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionInterface;
my $jci_AlwaysActionScriptCondition;
my $jsf_AlwaysActionScriptCondition__NAME = 'Always On/Off';

class org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition is org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition does org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_alwaysActionScriptConditionJPanel is rw = Any;
    has $.jf_isOn is rw = False;

    submethod TWEAK() { $jci_AlwaysActionScriptCondition or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition.jclinit; }

    method jclinit() {
        return if $jci_AlwaysActionScriptCondition;
        $jci_AlwaysActionScriptCondition = True;
        org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition.jclinit;
    }
    method jsget_NAME() is rw { $jci_AlwaysActionScriptCondition or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition.jclinit; $jsf_AlwaysActionScriptCondition__NAME }

    method initFields_AlwaysActionScriptCondition() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AlwaysActionScriptCondition_1($node is copy) {
        self.jinit_BasicProfileActionScriptCondition_2($jsf_AlwaysActionScriptCondition__NAME, $node);
        self.initFields_AlwaysActionScriptCondition();
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNode).defined)) {
            my $nodeList = $actionNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $childNode = $nodeList.item_1($index);
                if (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData').jsget_IS_ON) == 0)) {
                    my $booleanString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setIsOn_1($booleanString.booleanValue_0());
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Condition Unknown Node'));
                }
            }
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Action Script Condition Node Null'));
        }
        self.init_0();
        self;
    }
    method jinit_AlwaysActionScriptCondition_0() {
        self.jinit_BasicProfileActionScriptCondition_1($jsf_AlwaysActionScriptCondition__NAME);
        self.initFields_AlwaysActionScriptCondition();
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_alwaysActionScriptConditionJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel').new.jinit_AlwaysActionScriptConditionJPanel_1(self);
    }
    method isIsOn_0() {
        return $!jf_isOn;
    }
    method setIsOn_1($isOn is copy) {
        $!jf_isOn = $isOn;
    }
    method showDialog_0() {
        $!jf_alwaysActionScriptConditionJPanel.getAlwaysActionJDialog_0().setVisible_1(True);
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData').jsget_IS_ON, JR.c('java::lang::Boolean').toString_1(self.isIsOn_0()));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition::toXmlNode_1($document);
        $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData').jsget_NAME, self.toHashMap_0()));
        return $node;
    }
    method shouldProcess_1($frame is copy) {
        if (self.isIsOn_0()) {
            return self.org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition::shouldProcess_1($frame);
        }
        return False;
    }
    method log_0() {
        $!jf_logUtil.putF_3((JR.s('Is On: ') ~ JR.str(self.isIsOn_0())), self, 'log');
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition', org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition);

