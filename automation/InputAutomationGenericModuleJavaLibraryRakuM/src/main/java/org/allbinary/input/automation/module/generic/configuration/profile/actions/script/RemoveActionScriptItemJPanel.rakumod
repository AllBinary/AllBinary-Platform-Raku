# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
use v6.d;
need JR;
need java::lang::Object;
need java::awt::Panel;
need java::awt::event::ActionListener;
my $jci_RemoveActionScriptItemJPanel;
my $jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel is java::awt::Panel {
    has $.jf_logUtil is rw = Any;
    has $.jf_genericProfileActionJPanel is rw = Any;
    has $.jf_profileActionScriptConditionInterface is rw = Any;
    has $.jf_removeJButton is rw = Any;

    submethod TWEAK() { $jci_RemoveActionScriptItemJPanel or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel.jclinit; }

    method jclinit() {
        return if $jci_RemoveActionScriptItemJPanel;
        $jci_RemoveActionScriptItemJPanel = True;
        java::awt::Panel.jclinit;
    }

    method initFields_RemoveActionScriptItemJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_RemoveActionScriptItemJPanel_2($genericProfileActionJPanel is copy, $profileActionScriptConditionInterface is copy) {
        self.jinit_Panel_0();
        self.initFields_RemoveActionScriptItemJPanel();
        self.initComponents_0();
        $!jf_genericProfileActionJPanel = $genericProfileActionJPanel;
        $!jf_profileActionScriptConditionInterface = $profileActionScriptConditionInterface;
        self;
    }
    method initComponents_0() {
        $!jf_removeJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_0());
        $!jf_removeJButton.setText_1('Remove');
        $!jf_removeJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1').new.jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1(self));
        self.add_1($!jf_removeJButton);
    }
    method removeJButtonActionPerformed_1($evt is copy) {
        my $genericProfileAction = $!jf_genericProfileActionJPanel.getGenericProfileAction_0();
        if ((!($genericProfileAction).defined)) {
            $!jf_logUtil.putF_3('GenericProfileAction was null', self, 'removeJButtonActionPerformed');
            return;
        }
        $genericProfileAction.getGenericProfileActionScript_0().removeCondition_1($!jf_profileActionScriptConditionInterface);
        $!jf_genericProfileActionJPanel.updateProfileActionUI_0();
    }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1;
        $jci_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 = True;
    }

    method initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.removeJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel', org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1', org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1);

