# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::tree::DefaultMutableTreeNode;
need org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface;
my $jci_GenericProfileActionScript;
my $jsf_GenericProfileActionScript__NAME = 'Root';

class org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript is javax::swing::tree::DefaultMutableTreeNode does org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_genericProfileActionJPanel is rw = Any;
    has $.jf_profileActionConditionInterfaceVector is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionScript or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScript;
        $jci_GenericProfileActionScript = True;
        javax::swing::tree::DefaultMutableTreeNode.jclinit;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionScript or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript.jclinit; $jsf_GenericProfileActionScript__NAME }

    method initFields_GenericProfileActionScript() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_GenericProfileActionScript_2($genericProfileActionJPanel is copy, $node is copy) {
        self.jinit_DefaultMutableTreeNode_1($jsf_GenericProfileActionScript__NAME);
        self.initFields_GenericProfileActionScript();
        $!jf_genericProfileActionJPanel = $genericProfileActionJPanel;
        self.setProfileActionConditionInterfaceVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        my $actionScriptNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_SCRIPT, $node.getChildNodes_0());
        if ((($actionScriptNode).defined)) {
            my $nodeList = $actionScriptNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $actionConditionNode = $nodeList.item_1($index);
                if ((JR.same($actionConditionNode.getNodeType_0(), JR.c('org::w3c::dom::Node').jsget_ELEMENT_NODE))) {
                    self.addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory').getInstance_1($actionConditionNode));
                }
            }
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Profile Action Script Node Null'));
        }
        self;
    }
    method jinit_GenericProfileActionScript_1($genericProfileActionJPanel is copy) {
        self.jinit_DefaultMutableTreeNode_0();
        self.initFields_GenericProfileActionScript();
        $!jf_genericProfileActionJPanel = $genericProfileActionJPanel;
        self.setProfileActionConditionInterfaceVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        self;
    }
    method addCondition_1($profileActionScriptNodeInterface is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'addCondition');
        self.getProfileActionConditionInterfaceVector_0().add_1($profileActionScriptNodeInterface);
        self.add_1($profileActionScriptNodeInterface);
    }
    method removeCondition_1($profileActionScriptNodeInterface is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'removeCondition');
        self.getProfileActionConditionInterfaceVector_0().remove_1($profileActionScriptNodeInterface);
        self.remove_1($profileActionScriptNodeInterface);
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method getProfileActionConditionInterfaceVector_0() {
        return $!jf_profileActionConditionInterfaceVector;
    }
    method setProfileActionConditionInterfaceVector_1($profileActionConditionInterfaceVector is copy) {
        $!jf_profileActionConditionInterfaceVector = $profileActionConditionInterfaceVector;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_SCRIPT);
        my $vector = self.getProfileActionConditionInterfaceVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $profileActionConditionInterface = $vector.get_1($index);
            $node.appendChild_1($profileActionConditionInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript', org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript);

