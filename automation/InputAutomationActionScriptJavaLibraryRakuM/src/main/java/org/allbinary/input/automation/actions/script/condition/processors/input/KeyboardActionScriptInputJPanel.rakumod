# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_KeyboardActionScriptInputJPanel;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8;
my $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9;

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_keyActionScriptInputInterface is rw = Any;
    has $.jf_addKeyJLabel is rw = Any;
    has $.jf_delayBetweenJLabel is rw = Any;
    has $.jf_delayJTextField is rw = Any;
    has $.jf_holdTimeJLabel is rw = Any;
    has $.jf_inputAutomationTypeJComboBox is rw = Any;
    has $.jf_inputTypeJLabel is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_keyActionJButton is rw = Any;
    has $.jf_keyActionJDialog is rw = Any;
    has $.jf_keyIntegerJComboBox is rw = Any;
    has $.jf_keyNameJComboBox is rw = Any;
    has $.jf_normalJRadioButton is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_pressJRadioButton is rw = Any;
    has $.jf_releaseJRadioButton is rw = Any;
    has $.jf_sequenceJRadioButton is rw = Any;
    has $.jf_simultaneousJRadioButton is rw = Any;
    has $.jf_testJLabel is rw = Any;
    has $.jf_textJTextField is rw = Any;
    has $.jf_timeJTextField is rw = Any;
    has $.jf_titleJLabel is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel;
        $jci_KeyboardActionScriptInputJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_KeyboardActionScriptInputJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_KeyboardActionScriptInputJPanel_1($keyActionScriptInputInterface is copy) {
        self.jinit_JPanel_0();
        self.initFields_KeyboardActionScriptInputJPanel();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_keyActionScriptInputInterface = $keyActionScriptInputInterface;
        my $defaultComboBoxModel = JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_0();
        $defaultComboBoxModel.addElement_1(JR.c('org::allbinary::input::automation::robot::TempInputRobotNames').jsget_DX_NAME);
        $defaultComboBoxModel.addElement_1(JR.c('org::allbinary::input::automation::robot::InputRobot').jsget_NAME);
        $!jf_inputAutomationTypeJComboBox.setModel_1($defaultComboBoxModel);
        $!jf_keyNameJComboBox.setModel_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory').getInstance_0());
        $!jf_keyIntegerJComboBox.setModel_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory').getInstance_0());
        if ($!jf_keyActionScriptInputInterface.isNormal_0()) {
            $!jf_normalJRadioButton.setSelected_1(True);
            $!jf_pressJRadioButton.setSelected_1(False);
            $!jf_releaseJRadioButton.setSelected_1(False);
        } elsif ($!jf_keyActionScriptInputInterface.isPress_0()) {
            $!jf_normalJRadioButton.setSelected_1(False);
            $!jf_pressJRadioButton.setSelected_1(True);
            $!jf_releaseJRadioButton.setSelected_1(False);
        } elsif ($!jf_keyActionScriptInputInterface.isRelease_0()) {
            $!jf_normalJRadioButton.setSelected_1(False);
            $!jf_pressJRadioButton.setSelected_1(False);
            $!jf_releaseJRadioButton.setSelected_1(True);
        }
        self.set_0();
        self;
    }
    method set_0() {
        my $inputTypeComboBoxModel = $!jf_inputAutomationTypeJComboBox.getModel_0();
        $inputTypeComboBoxModel.setSelectedItem_1($!jf_keyActionScriptInputInterface.getInputRobotInterface_0().getName_0());
        $!jf_textJTextField.setText_1($!jf_keyActionScriptInputInterface.getText_0());
        $!jf_delayJTextField.setText_1(JR.c('java::lang::Integer').toString_1($!jf_keyActionScriptInputInterface.getDelayBetweenKeys_0()));
        $!jf_timeJTextField.setText_1(JR.c('java::lang::Integer').toString_1($!jf_keyActionScriptInputInterface.getTime_0()));
        $!jf_keyActionScriptInputInterface.log_0();
    }
    method updateInputType_0() {
        my $comboBoxModel = $!jf_inputAutomationTypeJComboBox.getModel_0();
        my $selectedItem = $comboBoxModel.getSelectedItem_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($selectedItem))) {
            $!jf_keyActionScriptInputInterface.setInputRobotInterface_1(JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_1($selectedItem));
        }
    }
    method getSelectedKey_0() {
        my $comboBoxModel = $!jf_keyNameJComboBox.getModel_0();
        my $selectedItem = $comboBoxModel.getSelectedItem_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($selectedItem))) {
            return JR.c('org::allbinary::input::KeySingletonFactory').getHashtable_0().get_1($selectedItem);
        }
        return Any;
    }
    method updateKeys_0() {
        my $text = $!jf_textJTextField.getText_0();
        $!jf_keyActionScriptInputInterface.setText_1($text);
    }
    method update_0() {
        self.updateInputType_0();
        self.updateKeys_0();
        $!jf_keyActionScriptInputInterface.setTime_1(JR.c('java::lang::Integer').valueOf_1($!jf_timeJTextField.getText_0()).intValue_0());
        $!jf_keyActionScriptInputInterface.log_0();
    }
    method getKeyActionJDialog_0() {
        return $!jf_keyActionJDialog;
    }
    method setKeyActionJDialog_1($keyActionJDialog is copy) {
        $!jf_keyActionJDialog = $keyActionJDialog;
    }
    method initComponents_0() {
        $!jf_keyActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_addKeyJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_keyNameJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_timeJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_holdTimeJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_inputAutomationTypeJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_inputTypeJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_delayJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_delayBetweenJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_testJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_textJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_pressJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_releaseJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_normalJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_simultaneousJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_sequenceJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_jPanel1 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_okJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_keyIntegerJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_keyActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_keyActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(255, 280));
        $!jf_titleJLabel.setHorizontalAlignment_1(JR.c('javax::swing::SwingConstants').jsget_CENTER);
        $!jf_titleJLabel.setText_1('Keyboard Input Options');
        $!jf_addKeyJLabel.setText_1('Add Key:');
        $!jf_keyNameJComboBox.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1(self));
        $!jf_timeJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_holdTimeJLabel.setText_1('Hold Time (ms):');
        $!jf_inputTypeJLabel.setText_1('Input Type:');
        $!jf_delayJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_delayBetweenJLabel.setText_1('Delay Between Keys (ms):');
        $!jf_testJLabel.setText_1('Text:');
        $!jf_textJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_pressJRadioButton.setText_1('Press');
        $!jf_pressJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_pressJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_pressJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1(self));
        $!jf_releaseJRadioButton.setText_1('Release');
        $!jf_releaseJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_releaseJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_releaseJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1(self));
        $!jf_normalJRadioButton.setSelected_1(True);
        $!jf_normalJRadioButton.setText_1('Normal');
        $!jf_normalJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_normalJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_normalJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1(self));
        $!jf_simultaneousJRadioButton.setSelected_1(True);
        $!jf_simultaneousJRadioButton.setText_1('Simultaneous');
        $!jf_simultaneousJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_simultaneousJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_simultaneousJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1(self));
        $!jf_sequenceJRadioButton.setText_1('Sequence');
        $!jf_sequenceJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_sequenceJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_sequenceJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1(self));
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.setHorizontalTextPosition_1(JR.c('javax::swing::SwingConstants').jsget_CENTER);
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1(self));
        $!jf_jPanel1.add_1($!jf_okJButton);
        $!jf_keyIntegerJComboBox.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1(self));
        my $keyActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_keyActionJDialog.getContentPane_0());
        $!jf_keyActionJDialog.getContentPane_0().setLayout_1($keyActionJDialogLayout);
        $keyActionJDialogLayout.setHorizontalGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addGroup_1($keyActionJDialogLayout.createParallelGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, False).addComponent_4($!jf_addKeyJLabel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_inputTypeJLabel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_4($!jf_inputAutomationTypeJComboBox, 0, 148, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_textJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 148, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_4($!jf_keyNameJComboBox, 0, 101, JR.c('java::lang::Short').jsget_MAX_VALUE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_keyIntegerJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 41, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)))).addComponent_4($!jf_testJLabel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 60, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_normalJRadioButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_pressJRadioButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_releaseJRadioButton).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 48, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_holdTimeJLabel).addGap_3(22, 22, 22).addComponent_4($!jf_timeJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 113, JR.c('java::lang::Short').jsget_MAX_VALUE)).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_delayBetweenJLabel).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 15, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_delayJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 68, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_simultaneousJRadioButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_sequenceJRadioButton))).addContainerGap_0()).addComponent_5($!jf_titleJLabel, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 229, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 229, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $keyActionJDialogLayout.setVerticalGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_titleJLabel).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_inputTypeJLabel).addComponent_4($!jf_inputAutomationTypeJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_addKeyJLabel).addComponent_4($!jf_keyIntegerJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_keyNameJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_testJLabel).addComponent_4($!jf_textJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_pressJRadioButton).addComponent_1($!jf_normalJRadioButton).addComponent_1($!jf_releaseJRadioButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_holdTimeJLabel).addComponent_4($!jf_timeJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_delayBetweenJLabel).addComponent_4($!jf_delayJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_simultaneousJRadioButton).addComponent_1($!jf_sequenceJRadioButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addContainerGap_0()));
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(100, 0));
        $!jf_keyActionJButton.setText_1('Edit');
        $!jf_keyActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9').new.jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1(self));
        $!jf_jLabel1.setText_1('Key:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 49, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_keyActionJButton)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_1($!jf_keyActionJButton)));
    }
    method prependText_1($integer is copy) {
        if ((($integer).defined)) {
            my $newKey = (JR.s((JR.s('&#') ~ JR.s($integer.toString_0()))) ~ JR.s(';'));
            $!jf_textJTextField.setText_1((JR.s($newKey) ~ JR.s($!jf_textJTextField.getText_0())));
        }
    }
    method keyIntegerJComboBoxActionPerformed_1($evt is copy) {
        $!jf_keyIntegerJComboBox.getSelectedIndex_0();
        $!jf_keyNameJComboBox.setSelectedIndex_1($!jf_keyIntegerJComboBox.getSelectedIndex_0());
    }
    method sequenceJRadioButtonActionPerformed_1($evt is copy) {
        if ($!jf_sequenceJRadioButton.isSelected_0()) {
            $!jf_delayJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ONE);
            $!jf_simultaneousJRadioButton.setSelected_1(False);
        }
    }
    method simultaneousJRadioButtonActionPerformed_1($evt is copy) {
        if ($!jf_simultaneousJRadioButton.isSelected_0()) {
            $!jf_delayJTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
            $!jf_sequenceJRadioButton.setSelected_1(False);
        }
    }
    method keyNameJComboBoxActionPerformed_1($evt is copy) {
        my $integer = self.getSelectedKey_0();
        self.prependText_1($integer);
        $!jf_keyIntegerJComboBox.setSelectedIndex_1($!jf_keyNameJComboBox.getSelectedIndex_0());
    }
    method okJButtonActionPerformed_1($evt is copy) {
        {
            self.update_0();
            self.getKeyActionJDialog_0().setVisible_1(False);
            CATCH { default {
                my $jcaughtN78980 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78980, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78980;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'okButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN78980);
                }
            } }
        }
    }
    method keyActionJButtonActionPerformed_1($evt is copy) {
        self.getKeyActionJDialog_0().setVisible_1(True);
    }
    method normalJRadioButtonActionPerformed_1($evt is copy) {
        if ($!jf_normalJRadioButton.isSelected_0()) {
            $!jf_keyActionScriptInputInterface.setNormal_0();
            $!jf_pressJRadioButton.setSelected_1(False);
            $!jf_releaseJRadioButton.setSelected_1(False);
        }
    }
    method releaseJRadioButtonActionPerformed_1($evt is copy) {
        if ($!jf_releaseJRadioButton.isSelected_0()) {
            $!jf_keyActionScriptInputInterface.setRelease_1(True);
            $!jf_keyActionScriptInputInterface.setPress_1(False);
            $!jf_pressJRadioButton.setSelected_1(False);
            $!jf_normalJRadioButton.setSelected_1(False);
        }
    }
    method pressJRadioButtonActionPerformed_1($evt is copy) {
        if ($!jf_pressJRadioButton.isSelected_0()) {
            $!jf_keyActionScriptInputInterface.setPress_1(True);
            $!jf_keyActionScriptInputInterface.setRelease_1(False);
            $!jf_releaseJRadioButton.setSelected_1(False);
            $!jf_normalJRadioButton.setSelected_1(False);
        }
    }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.keyNameJComboBoxActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.pressJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.releaseJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.normalJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.simultaneousJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.sequenceJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.keyIntegerJComboBoxActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9;
        $jci_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 = True;
    }

    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9() {
        self;
    }
        method jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.keyActionJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8);
JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9);

