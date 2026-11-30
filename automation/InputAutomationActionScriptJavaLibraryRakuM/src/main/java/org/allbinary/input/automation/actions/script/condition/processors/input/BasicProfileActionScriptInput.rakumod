# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor;
need org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface;
my $jci_BasicProfileActionScriptInput;

class org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput is org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor does org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_inputRobotInterface is rw = Any;
    has $.jf_time is rw = 0;

    submethod TWEAK() { $jci_BasicProfileActionScriptInput or org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptInput;
        $jci_BasicProfileActionScriptInput = True;
        org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor.jclinit;
    }

    method initFields_BasicProfileActionScriptInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicProfileActionScriptInput_2($label is copy, $node is copy) {
        self.jinit_BasicProfileActionScriptProcessor_2($label, $node);
        self.initFields_BasicProfileActionScriptInput();
        $!jf_logUtil.putF_3((JR.s(self.jf_commonStrings.jf_START) ~ JR.s($label)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        my $actionNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_TYPE, $node.getChildNodes_0());
        my $inputTypeString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($actionNode);
        my $timeNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_DELAY, $node.getChildNodes_0());
        if ((($timeNode).defined)) {
            my $delayString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($timeNode);
            self.setTime_1(JR.c('java::lang::Integer').valueOf_1($delayString).intValue_0());
        } else {
            self.setTime_1(0);
        }
        self.setInputRobotInterface_1(JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_1($inputTypeString));
        self;
    }
    method jinit_BasicProfileActionScriptInput_1($label is copy) {
        self.jinit_BasicProfileActionScriptProcessor_1($label);
        self.initFields_BasicProfileActionScriptInput();
        $!jf_logUtil.putF_3((JR.s(self.jf_commonStrings.jf_START) ~ JR.s($label)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        my $inputRobotFactory = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0();
        my $hashtable = $inputRobotFactory.get_0();
        my $set = $hashtable.keySet_0();
        my $iterator = $set.iterator_0();
        self.setInputRobotInterface_1($inputRobotFactory.get_1($iterator.next_0()));
        self.setTime_1(0);
        self;
    }
    method getTime_0() {
        return $!jf_time;
    }
    method setTime_1($time is copy) {
        $!jf_time = $time;
    }
    method BasicProfileActionScriptInput_toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_TYPE, self.getInputRobotInterface_0().getName_0());
        $hashMap.put_2(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_DELAY, JR.c('java::lang::Integer').toString_1(self.getTime_0()));
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_NAME, self.BasicProfileActionScriptInput_toHashMap_0());
        return $node;
    }
    method setInputRobotInterface_1($inputRobotInterface is copy) {
        $!jf_inputRobotInterface = $inputRobotInterface;
    }
    method getInputRobotInterface_0() {
        return $!jf_inputRobotInterface;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor::toString_0());
        $stringBuffer.append_1(' Input Type: ');
        if (((self.getInputRobotInterface_0()).defined)) {
            $stringBuffer.append_1(self.getInputRobotInterface_0().getName_0());
        } else {
            $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        }
        $stringBuffer.append_1(' Time: ');
        $stringBuffer.appendlong_1(self.getTime_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput', org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput);

