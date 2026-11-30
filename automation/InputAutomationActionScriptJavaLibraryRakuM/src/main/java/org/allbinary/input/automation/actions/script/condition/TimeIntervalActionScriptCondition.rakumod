# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition;
need org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionInterface;
my $jci_TimeIntervalActionScriptCondition;
my $jsf_TimeIntervalActionScriptCondition__NAME = 'Time Interval';

class org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition is org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition does org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_timeIntervalActionScriptConditionJPanel is rw = Any;
    has $.jf_timeHelper is rw = Any;

    submethod TWEAK() { $jci_TimeIntervalActionScriptCondition or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition.jclinit; }

    method jclinit() {
        return if $jci_TimeIntervalActionScriptCondition;
        $jci_TimeIntervalActionScriptCondition = True;
        org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition.jclinit;
    }
    method jsget_NAME() is rw { $jci_TimeIntervalActionScriptCondition or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition.jclinit; $jsf_TimeIntervalActionScriptCondition__NAME }

    method initFields_TimeIntervalActionScriptCondition() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TimeIntervalActionScriptCondition_1($node is copy) {
        self.jinit_BasicProfileActionScriptCondition_2($jsf_TimeIntervalActionScriptCondition__NAME, $node);
        self.initFields_TimeIntervalActionScriptCondition();
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNode).defined)) {
            my $nodeList = $actionNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $childNode = $nodeList.item_1($index);
                if (($childNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData').jsget_TIME) == 0)) {
                    my $interval = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($childNode);
                    self.setTimeDelayHelper_1(JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(JR.c('java::lang::Integer').valueOf_1($interval)));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Time Interval Action Script Condition Unknown Node'));
                }
            }
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Time Interval Action Script Condition Node Null'));
        }
        self.init_0();
        self;
    }
    method jinit_TimeIntervalActionScriptCondition_0() {
        self.jinit_BasicProfileActionScriptCondition_1($jsf_TimeIntervalActionScriptCondition__NAME);
        self.initFields_TimeIntervalActionScriptCondition();
        self.setTimeDelayHelper_1(JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0));
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_timeIntervalActionScriptConditionJPanel = JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel').new.jinit_TimeIntervalActionScriptConditionJPanel_1(self);
    }
    method showDialog_0() {
        $!jf_timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog_0().setVisible_1(True);
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData').jsget_TIME, JR.c('java::lang::Integer').toString_1($!jf_timeHelper.jf_delay));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition::toXmlNode_1($document);
        $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData').jsget_NAME, self.toHashMap_0()));
        return $node;
    }
    method log_0() {
        $!jf_logUtil.putF_3((JR.s('Time Interval: ') ~ JR.str($!jf_timeHelper.jf_delay)), self, 'log');
    }
    method getTimeDelayHelper_0() {
        return $!jf_timeHelper;
    }
    method setTimeDelayHelper_1($timeHelper is copy) {
        $!jf_timeHelper = $timeHelper;
    }
    method shouldProcess_1($frame is copy) {
        my $timeHelper = self.getTimeDelayHelper_0();
        if ($timeHelper.isTimeTNT_0()) {
            $timeHelper.setStartTimeTNT_0();
            return self.org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition::shouldProcess_1($frame);
        }
        return False;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition', org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition);

