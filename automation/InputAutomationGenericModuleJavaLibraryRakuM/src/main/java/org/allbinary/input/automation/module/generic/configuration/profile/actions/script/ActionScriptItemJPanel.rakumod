# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_ActionScriptItemJPanel;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::script::ActionScriptItemJPanel is javax::swing::JPanel {
    has $.jf_childActionScriptConditionJPanel is rw = Any;
    has $.jf_newActionScriptConditionJPanel is rw = Any;
    has $.jf_newActionScriptInputJPanel is rw = Any;
    has $.jf_removeJPanel is rw = Any;
    has $.jf_scriptItemJPanel is rw = Any;

    submethod TWEAK() { $jci_ActionScriptItemJPanel or org::allbinary::input::automation::module::generic::configuration::profile::actions::script::ActionScriptItemJPanel.jclinit; }

    method jclinit() {
        return if $jci_ActionScriptItemJPanel;
        $jci_ActionScriptItemJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ActionScriptItemJPanel() {
        self;
    }
    method jinit_ActionScriptItemJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_ActionScriptItemJPanel();
        self.initComponents_0();
        self;
    }
    method getNewActionScriptInputJPanel_0() {
        return $!jf_newActionScriptInputJPanel;
    }
    method setNewActionScriptInputJPanel_1($newActionScriptInputJPanel is copy) {
        $!jf_newActionScriptInputJPanel = $newActionScriptInputJPanel;
    }
    method getRemoveJPanel_0() {
        return $!jf_removeJPanel;
    }
    method setRemoveJPanel_1($removeJPanel is copy) {
        $!jf_removeJPanel = $removeJPanel;
    }
    method getScriptItemJPanel_0() {
        return $!jf_scriptItemJPanel;
    }
    method setScriptItemJPanel_1($scriptItemJPanel is copy) {
        $!jf_scriptItemJPanel = $scriptItemJPanel;
    }
    method getNewActionScriptConditionJPanel_0() {
        return $!jf_newActionScriptConditionJPanel;
    }
    method setNewActionScriptConditionJPanel_1($newActionScriptConditionJPanel is copy) {
        $!jf_newActionScriptConditionJPanel = $newActionScriptConditionJPanel;
    }
    method getChildActionScriptConditionJPanel_0() {
        return $!jf_childActionScriptConditionJPanel;
    }
    method setChildActionScriptConditionJPanel_1($childActionScriptConditionJPanel is copy) {
        $!jf_childActionScriptConditionJPanel = $childActionScriptConditionJPanel;
    }
    method initComponents_0() {
        $!jf_newActionScriptInputJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_childActionScriptConditionJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_newActionScriptConditionJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_scriptItemJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_removeJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_newActionScriptInputJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        my $childActionScriptConditionJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_childActionScriptConditionJPanel);
        $!jf_childActionScriptConditionJPanel.setLayout_1($childActionScriptConditionJPanelLayout);
        $childActionScriptConditionJPanelLayout.setHorizontalGroup_1($childActionScriptConditionJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 229, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $childActionScriptConditionJPanelLayout.setVerticalGroup_1($childActionScriptConditionJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 8, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $!jf_newActionScriptConditionJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $!jf_scriptItemJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
        $!jf_removeJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
        $!jf_removeJPanel.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(30, 20));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($!jf_scriptItemJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 167, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_removeJPanel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 56, JR.c('java::lang::Short').jsget_MAX_VALUE)).addComponent_4($!jf_newActionScriptInputJPanel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 229, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_newActionScriptConditionJPanel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 229, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_childActionScriptConditionJPanel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_scriptItemJPanel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 31, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_removeJPanel, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 31, JR.c('java::lang::Short').jsget_MAX_VALUE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_childActionScriptConditionJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_newActionScriptConditionJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 28, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_newActionScriptInputJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 30, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)));
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::ActionScriptItemJPanel', org::allbinary::input::automation::module::generic::configuration::profile::actions::script::ActionScriptItemJPanel);

