# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_TimeIntervalActionScriptConditionJPanel;
my $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1;
my $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2;

class org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_timeIntervalActionScriptConditionInterface is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_timeIntervalActionJButton is rw = Any;
    has $.jf_timeIntervalActionJDialog is rw = Any;
    has $.jf_timeIntervalJTextField is rw = Any;
    has $.jf_titleJLabel is rw = Any;

    submethod TWEAK() { $jci_TimeIntervalActionScriptConditionJPanel or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel.jclinit; }

    method jclinit() {
        return if $jci_TimeIntervalActionScriptConditionJPanel;
        $jci_TimeIntervalActionScriptConditionJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_TimeIntervalActionScriptConditionJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TimeIntervalActionScriptConditionJPanel_1($timeIntervalActionScriptConditionInterface is copy) {
        self.jinit_JPanel_0();
        self.initFields_TimeIntervalActionScriptConditionJPanel();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_timeIntervalActionScriptConditionInterface = $timeIntervalActionScriptConditionInterface;
        self.set_0();
        self;
    }
    method set_0() {
        self.getTimeIntervalJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($!jf_timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().jf_delay));
        $!jf_timeIntervalActionScriptConditionInterface.log_0();
    }
    method update_0() {
        $!jf_timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().jf_delay = JR.c('java::lang::Integer').valueOf_1(self.getTimeIntervalJTextField_0().getText_0());
        $!jf_timeIntervalActionScriptConditionInterface.log_0();
    }
    method getTimeIntervalJTextField_0() {
        return $!jf_timeIntervalJTextField;
    }
    method setTimeIntervalJTextField_1($timeIntervalJTextField is copy) {
        $!jf_timeIntervalJTextField = $timeIntervalJTextField;
    }
    method getTimeIntervalActionJDialog_0() {
        return $!jf_timeIntervalActionJDialog;
    }
    method setTimeIntervalActionJDialog_1($timeIntervalActionJDialog is copy) {
        $!jf_timeIntervalActionJDialog = $timeIntervalActionJDialog;
    }
    method initComponents_0() {
        $!jf_timeIntervalActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_okJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_timeIntervalJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_timeIntervalActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_timeIntervalActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(250, 150));
        $!jf_titleJLabel.setText_1('Time Interval Condition Options');
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1').new.jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1(self));
        $!jf_jLabel2.setText_1('Time (ms):');
        my $timeIntervalActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_timeIntervalActionJDialog.getContentPane_0());
        $!jf_timeIntervalActionJDialog.getContentPane_0().setLayout_1($timeIntervalActionJDialogLayout);
        $timeIntervalActionJDialogLayout.setHorizontalGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($timeIntervalActionJDialogLayout.createSequentialGroup_0().addGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, $timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(82, 82, 82).addComponent_1($!jf_okJButton)).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, $timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(32, 32, 32).addGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($timeIntervalActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_jLabel2).addGap_3(16, 16, 16).addComponent_4($!jf_timeIntervalJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 85, JR.c('java::lang::Short').jsget_MAX_VALUE)).addComponent_1($!jf_titleJLabel)))).addContainerGap_2(36, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $timeIntervalActionJDialogLayout.setVerticalGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($timeIntervalActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_titleJLabel).addGap_3(20, 20, 20).addGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel2).addComponent_4($!jf_timeIntervalJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addGap_3(15, 15, 15).addComponent_1($!jf_okJButton).addContainerGap_0()));
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(100, 0));
        $!jf_timeIntervalActionJButton.setText_1('Edit');
        $!jf_timeIntervalActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2').new.jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1(self));
        $!jf_jLabel1.setText_1('Time Interval:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_timeIntervalActionJButton)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_1($!jf_timeIntervalActionJButton)));
    }
    method okJButtonActionPerformed_1($evt is copy) {
        self.update_0();
        self.getTimeIntervalActionJDialog_0().setVisible_1(False);
    }
    method timeIntervalActionJButtonActionPerformed_1($evt is copy) {
        self.getTimeIntervalActionJDialog_0().setVisible_1(True);
    }
}

class org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1;
        $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 = True;
    }

    method initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2;
        $jci_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 = True;
    }

    method initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.timeIntervalActionJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel', org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel);
JR.register('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1', org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2', org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2);

