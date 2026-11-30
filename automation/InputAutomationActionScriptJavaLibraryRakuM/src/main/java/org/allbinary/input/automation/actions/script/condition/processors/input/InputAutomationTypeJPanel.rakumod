# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_InputAutomationTypeJPanel;

class org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeJPanel is javax::swing::JPanel {
    has $.jf_inputAutomationTypeJComboBox is rw = Any;
    has $.jf_jLabel1 is rw = Any;

    submethod TWEAK() { $jci_InputAutomationTypeJPanel or org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeJPanel.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationTypeJPanel;
        $jci_InputAutomationTypeJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_InputAutomationTypeJPanel() {
        self;
    }
    method jinit_InputAutomationTypeJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_InputAutomationTypeJPanel();
        self.initComponents_0();
        self;
    }
    method getInputAutomationTypeJComboBox_0() {
        return $!jf_inputAutomationTypeJComboBox;
    }
    method setInputAutomationTypeJComboBox_1($inputAutomationTypeJComboBox is copy) {
        $!jf_inputAutomationTypeJComboBox = $inputAutomationTypeJComboBox;
    }
    method initComponents_0() {
        $!jf_inputAutomationTypeJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_inputAutomationTypeJComboBox.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1(['DirectX', 'DirectX 8', 'Low Level', 'Java Robot',]));
        $!jf_jLabel1.setText_1('Input Type:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_inputAutomationTypeJComboBox, 0, 98, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_4($!jf_inputAutomationTypeJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)));
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeJPanel', org::allbinary::input::automation::actions::script::condition::processors::input::InputAutomationTypeJPanel);

