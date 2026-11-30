# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::actions::script::ProfileActionScriptItem;
need org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface;
my $jci_BasicProfileActionScriptCondition;

class org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition is org::allbinary::input::automation::actions::script::ProfileActionScriptItem does org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_profileActionProcessorInterfaceVector is rw = Any;
    has $.jf_profileActionConditionInterfaceVector is rw = Any;

    submethod TWEAK() { $jci_BasicProfileActionScriptCondition or org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition.jclinit; }

    method jclinit() {
        return if $jci_BasicProfileActionScriptCondition;
        $jci_BasicProfileActionScriptCondition = True;
        org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit;
    }

    method initFields_BasicProfileActionScriptCondition() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicProfileActionScriptCondition_2($label is copy, $node is copy) {
        self.jinit_ProfileActionScriptItem_2($label, $node);
        self.initFields_BasicProfileActionScriptCondition();
        self.init_0();
        my $nodeList = $node.getChildNodes_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $actionItemNode = $nodeList.item_1($index);
            if ((JR.same($actionItemNode.getNodeType_0(), JR.c('org::w3c::dom::Node').jsget_ELEMENT_NODE))) {
                if (($actionItemNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData').jsget_NAME) == 0)) {
                    self.addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory').getInstance_1($actionItemNode));
                } elsif (($actionItemNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_NAME) == 0)) {
                    self.addProcessor_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory').getInstance_1($actionItemNode));
                } elsif (($actionItemNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData').jsget_NAME) == 0)) {
                    self.addProcessor_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory').getInstance_1($actionItemNode));
                }
            }
        }
        }
        self;
    }
    method addProcessorNodes_1($node is copy) {
        my $nodeList = $node.getChildNodes_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $processorActionItemNode = $nodeList.item_1($index);
            if (($processorActionItemNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData').jsget_NAME) == 0)) {
                self.addProcessor_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory').getInstance_1($processorActionItemNode));
            } elsif (($processorActionItemNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData').jsget_NAME) == 0)) {
                self.addProcessor_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputFactory').getInstance_1($processorActionItemNode));
            }
        }
        }
    }
    method jinit_BasicProfileActionScriptCondition_1($label is copy) {
        self.jinit_ProfileActionScriptItem_1($label);
        self.initFields_BasicProfileActionScriptCondition();
        self.init_0();
        self;
    }
    method init_0() {
        self.setProfileActionProcessorInterfaceVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        self.setProfileActionConditionInterfaceVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        self.getJPopupMenu_0().add_1(self.getConditionJPopupMenu_0());
        self.getJPopupMenu_0().add_1(self.getInputJPopupMenu_0());
        self.getJPopupMenu_0().add_1(self.getOutputJPopupMenu_0());
    }
    method getConditionJPopupMenu_0() {
        my $jMenu = JR.c('org::allbinary::input::automation::actions::script::condition::JMenu').new.jinit_JMenu_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_CONDITION);
        my $jMenuItemColorAt = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_COLOR_AT);
        my $jMenuItemAlways = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_ALWAYS);
        my $jMenuItemTimeInterval = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_TIME_INTERVAL);
        $jMenuItemColorAt.addActionListener_1(self);
        $jMenuItemAlways.addActionListener_1(self);
        $jMenuItemTimeInterval.addActionListener_1(self);
        $jMenu.add_1($jMenuItemColorAt);
        $jMenu.add_1($jMenuItemAlways);
        $jMenu.add_1($jMenuItemTimeInterval);
        return $jMenu;
    }
    method getInputJPopupMenu_0() {
        my $jMenu = JR.c('org::allbinary::input::automation::actions::script::condition::JMenu').new.jinit_JMenu_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_INPUT);
        my $jMenuItemKey = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_KEY_INPUT);
        my $jMenuItemMouse = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_MOUSE_INPUT);
        my $jMenuItemJoystick = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_JOYSTICK_INPUT);
        $jMenuItemKey.addActionListener_1(self);
        $jMenuItemMouse.addActionListener_1(self);
        $jMenuItemJoystick.addActionListener_1(self);
        $jMenu.add_1($jMenuItemKey);
        $jMenu.add_1($jMenuItemMouse);
        $jMenu.add_1($jMenuItemJoystick);
        return $jMenu;
    }
    method getOutputJPopupMenu_0() {
        my $jMenu = JR.c('org::allbinary::input::automation::actions::script::condition::JMenu').new.jinit_JMenu_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_OUTPUT);
        my $jMenuItemImage = JR.c('org::allbinary::input::automation::actions::script::condition::JMenuItem').new.jinit_JMenuItem_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_IMAGE_OUTPUT);
        $jMenuItemImage.addActionListener_1(self);
        $jMenu.add_1($jMenuItemImage);
        return $jMenu;
    }
    method addProcessor_1($profileActionProcessorInterface is copy) {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'addInput');
        self.getProfileActionProcessorInterfaceVector_0().add_1($profileActionProcessorInterface);
        self.add_1($profileActionProcessorInterface);
    }
    method removeProcessor_1($profileActionProcessorInterface is copy) {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'removeInput');
        self.getProfileActionProcessorInterfaceVector_0().remove_1($profileActionProcessorInterface);
        self.remove_1($profileActionProcessorInterface);
    }
    method removeCondition_1($profileActionScriptNodeInterface is copy) {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'removeCondition');
        self.getProfileActionConditionInterfaceVector_0().remove_1($profileActionScriptNodeInterface);
        self.remove_1($profileActionScriptNodeInterface);
    }
    method addCondition_1($profileActionScriptNodeInterface is copy) {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'addCondition');
        self.getProfileActionConditionInterfaceVector_0().add_1($profileActionScriptNodeInterface);
        self.add_1($profileActionScriptNodeInterface);
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData').jsget_NAME);
        my $profileActionConditionInterfaceVector = self.getProfileActionConditionInterfaceVector_0();
        my $size = $profileActionConditionInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $profileActionConditionInterface = $profileActionConditionInterfaceVector.get_1($index);
            $node.appendChild_1($profileActionConditionInterface.toXmlNode_1($document));
        }
        }
        my $profileActionProcessorInterfaceVector = self.getProfileActionProcessorInterfaceVector_0();
        my $size2 = $profileActionProcessorInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            my $profileActionProcessorInterface = $profileActionProcessorInterfaceVector.get_1($index);
            $node.appendChild_1($profileActionProcessorInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
    method getProfileActionConditionInterfaceVector_0() {
        return $!jf_profileActionConditionInterfaceVector;
    }
    method setProfileActionConditionInterfaceVector_1($profileActionConditionInterfaceVector is copy) {
        $!jf_profileActionConditionInterfaceVector = $profileActionConditionInterfaceVector;
    }
    method actionPerformed_1($actionEvent is copy) {
        {
            self.org::allbinary::input::automation::actions::script::ProfileActionScriptItem::actionPerformed_1($actionEvent);
            if (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_DELETE) == 0)) {
                if (JR.instanceOf(self.getParent_0(), JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface'))) {
                    my $profileActionScriptNodeInterface = self.getParent_0();
                    $profileActionScriptNodeInterface.removeCondition_1(self);
                    JR.c('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory').getInstance_0().getJTreeInterface_0().updateJTree_0();
                }
            } elsif (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_COLOR_AT) == 0)) {
                self.addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition').new.jinit_ColorAtActionScriptCondition_0());
                self.updateTree_0();
            } elsif (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_ALWAYS) == 0)) {
                self.addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition').new.jinit_AlwaysActionScriptCondition_0());
                self.updateTree_0();
            } elsif (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_TIME_INTERVAL) == 0)) {
                self.addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition').new.jinit_TimeIntervalActionScriptCondition_0());
                self.updateTree_0();
            } elsif (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_KEY_INPUT) == 0)) {
                self.addProcessor_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput').new.jinit_KeyboardActionScriptInput_0());
                self.updateTree_0();
            } elsif (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_MOUSE_INPUT) == 0)) {
                self.addProcessor_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput').new.jinit_MouseActionScriptInput_0());
                self.updateTree_0();
            } elsif (($actionEvent.getActionCommand_0().compareTo_1(JR.c('org::allbinary::input::automation::actions::script::ProfileActionScriptItem').jsget_NEW_IMAGE_OUTPUT) == 0)) {
                self.addProcessor_1(JR.c('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput').new.jinit_ImageActionScriptOutput_0());
                self.updateTree_0();
            }
            CATCH { default {
                my $jcaughtN76079 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76079, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76079;
            $!jf_logUtil.put_4('Error', self, 'actionPerformed', $e);
                } else {
                    JR.throw($jcaughtN76079);
                }
            } }
        }
    }
    method getProfileActionProcessorInterfaceVector_0() {
        return $!jf_profileActionProcessorInterfaceVector;
    }
    method setProfileActionProcessorInterfaceVector_1($profileActionProcessorInterfaceVector is copy) {
        $!jf_profileActionProcessorInterfaceVector = $profileActionProcessorInterfaceVector;
    }
    method updateTree_0() {
        JR.c('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory').getInstance_0().getJTreeInterface_0().updateJTree_0();
        my $treePath = JR.c('javax::swing::tree::TreePath').new.jinit_TreePath_1(self);
        JR.c('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory').getInstance_0().getJTreeInterface_0().getActionScriptJTree_0().expandPath_1($treePath);
    }
    method shouldProcess_1($frame is copy) {
        my $profileActionConditionInterfaceVector = self.getProfileActionConditionInterfaceVector_0();
        my $size = $profileActionConditionInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $profileActionScriptConditionInterface = $profileActionConditionInterfaceVector.get_1($index);
            if ((!$profileActionScriptConditionInterface.shouldProcess_1($frame))) {
                return False;
            }
        }
        }
        return True;
    }
    method process_1($frame is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Start - Processing ').appendint_1(self.getProfileActionProcessorInterfaceVector_0().size_0()).append_1(' inputs').toString_0(), self, self.jf_commonStrings.jf_PROCESS);
        my $profileActionProcessorInterfaceVector = self.getProfileActionProcessorInterfaceVector_0();
        my $size = $profileActionProcessorInterfaceVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $profileActionScriptProcessorInterface = $profileActionProcessorInterfaceVector.get_1($index);
            $profileActionScriptProcessorInterface.process_1($frame);
        }
        }
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition', org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition);

