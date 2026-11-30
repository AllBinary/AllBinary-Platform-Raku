# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_MouseActionScriptInputJPanel;
my $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1;
my $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2;
my $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3;

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_mouseActionScriptInputInterface is rw = Any;
    has $.jf_button1JCheckBox is rw = Any;
    has $.jf_button2JCheckBox is rw = Any;
    has $.jf_inputAutomationTypeJComboBox is rw = Any;
    has $.jf_inputTypeJLabel is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLabel3 is rw = Any;
    has $.jf_jLabel4 is rw = Any;
    has $.jf_jLabel5 is rw = Any;
    has $.jf_jLabel6 is rw = Any;
    has $.jf_mouseActionJButton is rw = Any;
    has $.jf_mouseActionJDialog is rw = Any;
    has $.jf_mouseDelayJTextField is rw = Any;
    has $.jf_mouseXJTextField is rw = Any;
    has $.jf_mouseYJTextField is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_titleJLabel is rw = Any;

    submethod TWEAK() { $jci_MouseActionScriptInputJPanel or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel.jclinit; }

    method jclinit() {
        return if $jci_MouseActionScriptInputJPanel;
        $jci_MouseActionScriptInputJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_MouseActionScriptInputJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_MouseActionScriptInputJPanel_1($mouseActionScriptInputInterface is copy) {
        self.jinit_JPanel_0();
        self.initFields_MouseActionScriptInputJPanel();
        $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.str($mouseActionScriptInputInterface)), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_mouseActionScriptInputInterface = $mouseActionScriptInputInterface;
        my $defaultComboBoxModel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_0();
        $defaultComboBoxModel.addElement_1(JR.c('org::allbinary::input::automation::robot::TempInputRobotNames').jsget_LOW_NAME);
        $defaultComboBoxModel.addElement_1(JR.c('org::allbinary::input::automation::robot::TempInputRobotNames').jsget_SYS_NAME);
        $defaultComboBoxModel.addElement_1(JR.c('org::allbinary::input::automation::robot::InputRobot').jsget_NAME);
        $!jf_inputAutomationTypeJComboBox.setModel_1($defaultComboBoxModel);
        self.set_0();
        self;
    }
    method set_0() {
        my $inputTypeComboBoxModel = $!jf_inputAutomationTypeJComboBox.getModel_0();
        $inputTypeComboBoxModel.setSelectedItem_1($!jf_mouseActionScriptInputInterface.getInputRobotInterface_0().getName_0());
        if ((!JR.same((JR.bitop('BINARY_AND', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK)), 0))) {
            $!jf_button1JCheckBox.setSelected_1(True);
        } else {
            $!jf_button1JCheckBox.setSelected_1(False);
        }
        if ((!JR.same((JR.bitop('BINARY_AND', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK)), 0))) {
            $!jf_button2JCheckBox.setSelected_1(True);
        } else {
            $!jf_button2JCheckBox.setSelected_1(False);
        }
        $!jf_mouseDelayJTextField.setText_1(JR.c('java::lang::Integer').toString_1($!jf_mouseActionScriptInputInterface.getTime_0()));
        $!jf_mouseXJTextField.setText_1(JR.c('java::lang::Integer').toString_1($!jf_mouseActionScriptInputInterface.getPoint_0().jf_x));
        $!jf_mouseYJTextField.setText_1(JR.c('java::lang::Integer').toString_1($!jf_mouseActionScriptInputInterface.getPoint_0().jf_y));
        $!jf_mouseActionScriptInputInterface.log_0();
    }
    method updateInputType_0() {
        my $comboBoxModel = $!jf_inputAutomationTypeJComboBox.getModel_0();
        my $selectedItem = $comboBoxModel.getSelectedItem_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($selectedItem))) {
            $!jf_mouseActionScriptInputInterface.setInputRobotInterface_1(JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_1($selectedItem));
        }
    }
    method update_0() {
        self.updateInputType_0();
        $!jf_mouseActionScriptInputInterface.setTime_1(JR.c('java::lang::Integer').valueOf_1($!jf_mouseDelayJTextField.getText_0()));
        $!jf_logUtil.putF_3((JR.s('Button State: ') ~ JR.str($!jf_mouseActionScriptInputInterface.getButtonClicks_0())), self, 'update');
        if ($!jf_button1JCheckBox.isSelected_0()) {
            if ((JR.same((JR.bitop('BINARY_AND', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK)), 0))) {
                $!jf_mouseActionScriptInputInterface.setButtonClicks_1(JR.bitop('BINARY_OR', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK));
                $!jf_logUtil.putF_3((JR.s('Button 1 Selected: ') ~ JR.str($!jf_mouseActionScriptInputInterface.getButtonClicks_0())), self, 'update');
            }
        } else {
            if ((!JR.same((JR.bitop('BINARY_AND', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK)), 0))) {
                $!jf_mouseActionScriptInputInterface.setButtonClicks_1(JR.bitop('XOR', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK));
                $!jf_logUtil.putF_3((JR.s('Button 1 Deselected: ') ~ JR.str($!jf_mouseActionScriptInputInterface.getButtonClicks_0())), self, 'update');
            }
        }
        if ($!jf_button2JCheckBox.isSelected_0()) {
            if ((JR.same((JR.bitop('BINARY_AND', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK)), 0))) {
                $!jf_mouseActionScriptInputInterface.setButtonClicks_1(JR.bitop('BINARY_OR', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK));
                $!jf_logUtil.putF_3((JR.s('Button 2 Selected: ') ~ JR.str($!jf_mouseActionScriptInputInterface.getButtonClicks_0())), self, 'update');
            }
        } else {
            if ((!JR.same((JR.bitop('BINARY_AND', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK)), 0))) {
                $!jf_mouseActionScriptInputInterface.setButtonClicks_1(JR.bitop('XOR', $!jf_mouseActionScriptInputInterface.getButtonClicks_0(), JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK));
                $!jf_logUtil.putF_3((JR.s('Button 2 Deselected: ') ~ JR.str($!jf_mouseActionScriptInputInterface.getButtonClicks_0())), self, 'update');
            }
        }
        my $mouseXString = $!jf_mouseXJTextField.getText_0();
        if (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($mouseXString)) && JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($mouseXString))) {
            $!jf_mouseActionScriptInputInterface.getPoint_0().jf_x = JR.c('java::lang::Integer').parseInt_1($mouseXString);
        }
        my $mouseYString = $!jf_mouseYJTextField.getText_0();
        if (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($mouseYString)) && JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($mouseYString))) {
            $!jf_mouseActionScriptInputInterface.getPoint_0().jf_y = JR.c('java::lang::Integer').parseInt_1($mouseYString);
        }
        $!jf_mouseActionScriptInputInterface.log_0();
    }
    method getMouseActionJDialog_0() {
        return $!jf_mouseActionJDialog;
    }
    method setMouseActionJDialog_1($mouseActionJDialog is copy) {
        $!jf_mouseActionJDialog = $mouseActionJDialog;
    }
    method initComponents_0() {
        $!jf_mouseActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_okJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel3 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_button1JCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_button2JCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_jLabel4 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_mouseXJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel5 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_mouseYJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_inputTypeJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_inputAutomationTypeJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_jLabel6 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_mouseDelayJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_mouseActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_mouseActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(275, 185));
        $!jf_titleJLabel.setText_1('Mouse Input Options');
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1').new.jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1(self));
        $!jf_jLabel2.setText_1('Buttons:');
        $!jf_jLabel3.setText_1('Move To:');
        $!jf_button1JCheckBox.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ONE);
        $!jf_button1JCheckBox.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_button1JCheckBox.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_button2JCheckBox.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_TWO);
        $!jf_button2JCheckBox.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_button2JCheckBox.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_button2JCheckBox.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2').new.jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1(self));
        $!jf_jLabel4.setText_1('x:');
        $!jf_mouseXJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_jLabel5.setText_1('y:');
        $!jf_mouseYJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_inputTypeJLabel.setText_1('Input Type:');
        $!jf_jLabel6.setText_1('Delay:');
        $!jf_mouseDelayJTextField.setText_1('100');
        my $mouseActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_mouseActionJDialog.getContentPane_0());
        $!jf_mouseActionJDialog.getContentPane_0().setLayout_1($mouseActionJDialogLayout);
        $mouseActionJDialogLayout.setHorizontalGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_inputTypeJLabel).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_jLabel2).addGap_3(25, 25, 25)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_jLabel3).addComponent_1($!jf_jLabel6)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED))).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_5($!jf_mouseDelayJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 154, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_titleJLabel).addGap_3(45, 45, 45)).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_inputAutomationTypeJComboBox, 0, 154, JR.c('java::lang::Short').jsget_MAX_VALUE)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_button1JCheckBox).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_button2JCheckBox)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_okJButton)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_jLabel4).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 5, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_mouseXJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 59, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel5).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_mouseYJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 62, JR.c('java::lang::Short').jsget_MAX_VALUE))))).addContainerGap_0()));
        $mouseActionJDialogLayout.setVerticalGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_titleJLabel).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_inputTypeJLabel).addComponent_4($!jf_inputAutomationTypeJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_jLabel2, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 15, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_button1JCheckBox).addComponent_1($!jf_button2JCheckBox))).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel6).addComponent_4($!jf_mouseDelayJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel3).addComponent_1($!jf_jLabel4).addComponent_1($!jf_jLabel5).addComponent_4($!jf_mouseYJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_mouseXJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_okJButton).addContainerGap_0()));
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(100, 0));
        $!jf_mouseActionJButton.setText_1('Edit');
        $!jf_mouseActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3').new.jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1(self));
        $!jf_jLabel1.setText_1('Mouse:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 36, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_mouseActionJButton)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_1($!jf_mouseActionJButton)));
    }
    method button2JCheckBoxActionPerformed_1($evt is copy) {
    }
    method okJButtonActionPerformed_1($evt is copy) {
        {
            self.update_0();
            self.getMouseActionJDialog_0().setVisible_1(False);
            CATCH { default {
                my $jcaughtN77491 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77491, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77491;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'okButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN77491);
                }
            } }
        }
    }
    method mouseActionJButtonActionPerformed_1($evt is copy) {
        self.getMouseActionJDialog_0().setVisible_1(True);
    }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1;
        $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 = True;
    }

    method initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2;
        $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 = True;
    }

    method initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.button2JCheckBoxActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3;
        $jci_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 = True;
    }

    method initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.mouseActionJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel', org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1', org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2', org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3', org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3);

