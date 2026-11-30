# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::tree::DefaultMutableTreeNode;
need org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface;
need java::awt::event::ActionListener;
my $jci_ProfileActionScriptItem;
my $jsf_ProfileActionScriptItem__EDIT = 'Edit';
my $jsf_ProfileActionScriptItem__DELETE = 'Delete';
my $jsf_ProfileActionScriptItem__NEW_CONDITION = 'New Condition';
my $jsf_ProfileActionScriptItem__NEW_INPUT = 'New Input';
my $jsf_ProfileActionScriptItem__NEW_OUTPUT = 'New Output';
my $jsf_ProfileActionScriptItem__NEW_COLOR_AT = 'Color At';
my $jsf_ProfileActionScriptItem__NEW_TIME_INTERVAL = 'Time Interval';
my $jsf_ProfileActionScriptItem__NEW_ALWAYS = 'Always On/Off';
my $jsf_ProfileActionScriptItem__NEW_KEY_INPUT = 'Key';
my $jsf_ProfileActionScriptItem__NEW_MOUSE_INPUT = 'Mouse';
my $jsf_ProfileActionScriptItem__NEW_JOYSTICK_INPUT = 'Joystick';
my $jsf_ProfileActionScriptItem__NEW_IMAGE_OUTPUT = 'Image';

class org::allbinary::input::automation::actions::script::ProfileActionScriptItem is javax::swing::tree::DefaultMutableTreeNode does org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface does java::awt::event::ActionListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_jPopupMenu is rw = Any;

    submethod TWEAK() { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; }

    method jclinit() {
        return if $jci_ProfileActionScriptItem;
        $jci_ProfileActionScriptItem = True;
        javax::swing::tree::DefaultMutableTreeNode.jclinit;
    }
    method jsget_EDIT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__EDIT }
    method jsget_DELETE() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__DELETE }
    method jsget_NEW_CONDITION() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_CONDITION }
    method jsget_NEW_INPUT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_INPUT }
    method jsget_NEW_OUTPUT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_OUTPUT }
    method jsget_NEW_COLOR_AT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_COLOR_AT }
    method jsget_NEW_TIME_INTERVAL() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_TIME_INTERVAL }
    method jsget_NEW_ALWAYS() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_ALWAYS }
    method jsget_NEW_KEY_INPUT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_KEY_INPUT }
    method jsget_NEW_MOUSE_INPUT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_MOUSE_INPUT }
    method jsget_NEW_JOYSTICK_INPUT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_JOYSTICK_INPUT }
    method jsget_NEW_IMAGE_OUTPUT() is rw { $jci_ProfileActionScriptItem or org::allbinary::input::automation::actions::script::ProfileActionScriptItem.jclinit; $jsf_ProfileActionScriptItem__NEW_IMAGE_OUTPUT }

    method initFields_ProfileActionScriptItem() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ProfileActionScriptItem_2($label is copy, $node is copy) {
        self.jinit_DefaultMutableTreeNode_1($label);
        self.initFields_ProfileActionScriptItem();
        self.init_0();
        $!jf_logUtil.putF_3((JR.s('Label: ') ~ JR.s($label)), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method jinit_ProfileActionScriptItem_1($label is copy) {
        self.jinit_DefaultMutableTreeNode_1($label);
        self.initFields_ProfileActionScriptItem();
        self.init_0();
        $!jf_logUtil.putF_3((JR.s('Label: ') ~ JR.s($label)), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method init_0() {
        self.setJPopupMenu_1(JR.c('org::allbinary::input::automation::actions::script::JPopupMenu').new.jinit_JPopupMenu_0());
        my $jMenuItemEdit = JR.c('org::allbinary::input::automation::actions::script::JMenuItem').new.jinit_JMenuItem_1($jsf_ProfileActionScriptItem__EDIT);
        my $jMenuItemDelete = JR.c('org::allbinary::input::automation::actions::script::JMenuItem').new.jinit_JMenuItem_1($jsf_ProfileActionScriptItem__DELETE);
        $jMenuItemEdit.addActionListener_1(self);
        $jMenuItemDelete.addActionListener_1(self);
        self.getJPopupMenu_0().add_1($jMenuItemEdit);
        self.getJPopupMenu_0().add_1($jMenuItemDelete);
    }
    method process_1($frame is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getJPopupMenu_0() {
        return $!jf_jPopupMenu;
    }
    method showDialog_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method actionPerformed_1($actionEvent is copy) {
        if (($actionEvent.getActionCommand_0().compareTo_1($jsf_ProfileActionScriptItem__EDIT) == 0)) {
            self.showDialog_0();
        }
    }
    method setJPopupMenu_1($jPopupMenu is copy) {
        $!jf_jPopupMenu = $jPopupMenu;
    }
}


JR.register('org::allbinary::input::automation::actions::script::ProfileActionScriptItem', org::allbinary::input::automation::actions::script::ProfileActionScriptItem);

