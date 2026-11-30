# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_AlwaysActionScriptConditionJPanel;
my $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1;
my $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2;

class org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_alwaysActionScriptConditionInterface is rw = Any;
    has $.jf_alwaysActionJButton is rw = Any;
    has $.jf_alwaysActionJDialog is rw = Any;
    has $.jf_alwaysJComboBox is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_titleJLabel is rw = Any;

    submethod TWEAK() { $jci_AlwaysActionScriptConditionJPanel or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel.jclinit; }

    method jclinit() {
        return if $jci_AlwaysActionScriptConditionJPanel;
        $jci_AlwaysActionScriptConditionJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_AlwaysActionScriptConditionJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AlwaysActionScriptConditionJPanel_1($alwaysActionScriptConditionInterface is copy) {
        self.jinit_JPanel_0();
        self.initFields_AlwaysActionScriptConditionJPanel();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_alwaysActionScriptConditionInterface = $alwaysActionScriptConditionInterface;
        self.set_0();
        self;
    }
    method set_0() {
        if ($!jf_alwaysActionScriptConditionInterface.isIsOn_0()) {
            $!jf_alwaysJComboBox.setSelectedIndex_1(0);
        } else {
            $!jf_alwaysJComboBox.setSelectedIndex_1(1);
        }
        $!jf_alwaysActionScriptConditionInterface.log_0();
    }
    method update_0() {
        if ((JR.same($!jf_alwaysJComboBox.getSelectedIndex_0(), 0))) {
            $!jf_alwaysActionScriptConditionInterface.setIsOn_1(True);
        } else {
            $!jf_alwaysActionScriptConditionInterface.setIsOn_1(False);
        }
        $!jf_alwaysActionScriptConditionInterface.log_0();
    }
    method getAlwaysActionJDialog_0() {
        return $!jf_alwaysActionJDialog;
    }
    method setAlwaysActionJDialog_1($alwaysActionJDialog is copy) {
        $!jf_alwaysActionJDialog = $alwaysActionJDialog;
    }
    method initComponents_0() {
        $!jf_alwaysActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_okJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_alwaysJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_alwaysActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_alwaysActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(250, 150));
        $!jf_titleJLabel.setText_1('Always Condition Options');
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1').new.jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1(self));
        $!jf_jLabel2.setText_1('On:');
        $!jf_alwaysJComboBox.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1(['true', 'false',]));
        my $alwaysActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_alwaysActionJDialog.getContentPane_0());
        $!jf_alwaysActionJDialog.getContentPane_0().setLayout_1($alwaysActionJDialogLayout);
        $alwaysActionJDialogLayout.setHorizontalGroup_1($alwaysActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addGroup_1($alwaysActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(47, 47, 47).addGroup_1($alwaysActionJDialogLayout.createParallelGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, False).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $alwaysActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_jLabel2).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_alwaysJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addComponent_1($!jf_titleJLabel))).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(79, 79, 79).addComponent_1($!jf_okJButton))).addContainerGap_2(45, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $alwaysActionJDialogLayout.setVerticalGroup_1($alwaysActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_titleJLabel).addGap_3(20, 20, 20).addGroup_1($alwaysActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_4($!jf_alwaysJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel2)).addGap_3(15, 15, 15).addComponent_1($!jf_okJButton).addContainerGap_0()));
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(100, 0));
        $!jf_alwaysActionJButton.setText_1('Edit');
        $!jf_alwaysActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2').new.jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1(self));
        $!jf_jLabel1.setText_1('Always:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 33, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_alwaysActionJButton)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_1($!jf_alwaysActionJButton)));
    }
    method okJButtonActionPerformed_1($evt is copy) {
        self.update_0();
        self.getAlwaysActionJDialog_0().setVisible_1(False);
    }
    method alwaysActionJButtonActionPerformed_1($evt is copy) {
        self.getAlwaysActionJDialog_0().setVisible_1(True);
    }
}

class org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1;
        $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 = True;
    }

    method initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2;
        $jci_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 = True;
    }

    method initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.alwaysActionJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel', org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel);
JR.register('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1', org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2', org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2);

