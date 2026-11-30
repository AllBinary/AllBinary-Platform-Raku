# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_GenericProfileActionJPanel;
my $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1;
my $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2;
my $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_genericProfileAction is rw = Any;
    has $.jf_genericProfileActionScriptJPanel is rw = Any;
    has $.jf_blankProfileActionScriptJPanel is rw = Any;
    has $.jf_genericProfileActionScriptJScrollPane is rw = Any;
    has $.jf_ifJLabel is rw = Any;
    has $.jf_newAlwaysJButton is rw = Any;
    has $.jf_newColorAtJButton is rw = Any;
    has $.jf_newTimeIntervalJButton is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionJPanel or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionJPanel;
        $jci_GenericProfileActionJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_GenericProfileActionJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericProfileActionJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_GenericProfileActionJPanel();
        self.initComponents_0();
        self;
    }
    method updateProfileActionUI_0() {
        $!jf_blankProfileActionScriptJPanel.removeAll_0();
        my $genericProfileActionScriptJPanel = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel').new.jinit_GenericProfileActionScriptJPanel_0();
        JR.c('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory').getInstance_0().set_1($genericProfileActionScriptJPanel);
        self.setGenericProfileActionScriptJPanel_1($genericProfileActionScriptJPanel);
        self.getGenericProfileActionScriptJPanel_0().setGenericProfileActionScript_1(self.getGenericProfileAction_0().getGenericProfileActionScript_0());
        self.getGenericProfileActionScriptJPanel_0().updateJTree_0();
        my $layout = $!jf_blankProfileActionScriptJPanel.getLayout_0();
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 395, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4(self.getGenericProfileActionScriptJPanel_0(), JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 256, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4(self.getGenericProfileActionScriptJPanel_0(), JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
        $!jf_logUtil.putF_3('Updated UI', self, 'updateUI');
    }
    method getGenericProfileAction_0() {
        return $!jf_genericProfileAction;
    }
    method setGenericProfileAction_1($genericProfileAction is copy) {
        $!jf_genericProfileAction = $genericProfileAction;
    }
    method getGenericProfileActionScriptJPanel_0() {
        return $!jf_genericProfileActionScriptJPanel;
    }
    method setGenericProfileActionScriptJPanel_1($genericProfileActionScriptJPanel is copy) {
        $!jf_genericProfileActionScriptJPanel = $genericProfileActionScriptJPanel;
    }
    method initComponents_0() {
        $!jf_genericProfileActionScriptJScrollPane = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_blankProfileActionScriptJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_ifJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_newColorAtJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_newTimeIntervalJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_newAlwaysJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(440, 275));
        self.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(440, 275));
        $!jf_genericProfileActionScriptJScrollPane.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(474, 270));
        $!jf_blankProfileActionScriptJPanel.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(400, 200));
        my $blankProfileActionScriptJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_blankProfileActionScriptJPanel);
        $!jf_blankProfileActionScriptJPanel.setLayout_1($blankProfileActionScriptJPanelLayout);
        $blankProfileActionScriptJPanelLayout.setHorizontalGroup_1($blankProfileActionScriptJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 9996, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $blankProfileActionScriptJPanelLayout.setVerticalGroup_1($blankProfileActionScriptJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 9967, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $!jf_genericProfileActionScriptJScrollPane.setViewportView_1($!jf_blankProfileActionScriptJPanel);
        $!jf_ifJLabel.setText_1('Conditions:');
        $!jf_newColorAtJButton.setText_1('Color Range At');
        $!jf_newColorAtJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1').new.jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1(self));
        $!jf_newTimeIntervalJButton.setText_1('Time Interval');
        $!jf_newTimeIntervalJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2').new.jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1(self));
        $!jf_newAlwaysJButton.setText_1('Always On/Off');
        $!jf_newAlwaysJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3').new.jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1(self));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_ifJLabel).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_newColorAtJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_newTimeIntervalJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_newAlwaysJButton).addContainerGap_2(61, JR.c('java::lang::Short').jsget_MAX_VALUE)).addComponent_4($!jf_genericProfileActionScriptJScrollPane, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 440, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_4($!jf_ifJLabel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 14, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_newColorAtJButton).addComponent_1($!jf_newTimeIntervalJButton).addComponent_1($!jf_newAlwaysJButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_genericProfileActionScriptJScrollPane, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 246, JR.c('java::lang::Short').jsget_MAX_VALUE)));
    }
    method newTimeIntervalJButtonActionPerformed_1($evt is copy) {
        $!jf_logUtil.putF_3('New Time Interval Action Condition', self, 'newTimeIntervalJButtonActionPerformed');
        self.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition').new.jinit_TimeIntervalActionScriptCondition_0());
        self.updateProfileActionUI_0();
    }
    method newAlwaysJButtonActionPerformed_1($evt is copy) {
        $!jf_logUtil.putF_3('New EveryTime Action Condition', self, 'newEveryTimeJButtonActionPerformed');
        self.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition').new.jinit_AlwaysActionScriptCondition_0());
        self.updateProfileActionUI_0();
    }
    method newColorAtJButtonActionPerformed_1($evt is copy) {
        $!jf_logUtil.putF_3('New Color At Action Condition', self, 'newColorAtJButtonActionPerformed');
        self.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition').new.jinit_ColorAtActionScriptCondition_0());
        self.updateProfileActionUI_0();
    }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1;
        $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 = True;
    }

    method initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.newColorAtJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2;
        $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 = True;
    }

    method initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.newTimeIntervalJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3;
        $jci_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 = True;
    }

    method initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.newAlwaysJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3);

