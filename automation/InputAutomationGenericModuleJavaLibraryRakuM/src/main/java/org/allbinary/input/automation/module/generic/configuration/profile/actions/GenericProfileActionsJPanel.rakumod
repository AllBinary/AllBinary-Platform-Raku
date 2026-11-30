# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need javax::swing::event::ListSelectionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_GenericProfileActionsJPanel;
my $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1;
my $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2;
my $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3;
my $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4;
my $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_genericProfileActions is rw = Any;
    has $.jf_genericProfileActionJPanel is rw = Any;
    has $.jf_blankGenericProfileActionJPanel is rw = Any;
    has $.jf_deleteActionJButton is rw = Any;
    has $.jf_genericProfileActionsJList is rw = Any;
    has $.jf_genericProfileActionsJPanel is rw = Any;
    has $.jf_genericProfileActionsJScrollPane is rw = Any;
    has $.jf_newActionJButton is rw = Any;
    has $.jf_newProfileActionJDialog is rw = Any;
    has $.jf_newProfileActionJLabel is rw = Any;
    has $.jf_newProfileActionJTextField is rw = Any;
    has $.jf_okNewProfileActionJButton is rw = Any;
    has $.jf_saveJButton is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionsJPanel or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsJPanel;
        $jci_GenericProfileActionsJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_GenericProfileActionsJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_GenericProfileActionsJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_GenericProfileActionsJPanel();
        self.initComponents_0();
        self;
    }
    method initComponents_0() {
        $!jf_newProfileActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_newProfileActionJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_okNewProfileActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_newProfileActionJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_genericProfileActionsJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_genericProfileActionsJScrollPane = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_genericProfileActionsJList = JR.c('javax::swing::JList').new.jinit_JList_0();
        $!jf_newActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_deleteActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_saveJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_blankGenericProfileActionJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_newProfileActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(250, 150));
        $!jf_newProfileActionJDialog.setResizable_1(False);
        $!jf_newProfileActionJLabel.setText_1('New Action Name');
        $!jf_okNewProfileActionJButton.setText_1('Ok');
        $!jf_okNewProfileActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1').new.jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1(self));
        my $newProfileActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_newProfileActionJDialog.getContentPane_0());
        $!jf_newProfileActionJDialog.getContentPane_0().setLayout_1($newProfileActionJDialogLayout);
        $newProfileActionJDialogLayout.setHorizontalGroup_1($newProfileActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGroup_1($newProfileActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(93, 93, 93).addComponent_1($!jf_okNewProfileActionJButton)).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(75, 75, 75).addComponent_1($!jf_newProfileActionJLabel)).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(29, 29, 29).addComponent_4($!jf_newProfileActionJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 178, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))).addContainerGap_2(34, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $newProfileActionJDialogLayout.setVerticalGroup_1($newProfileActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $newProfileActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_newProfileActionJLabel).addGap_3(21, 21, 21).addComponent_4($!jf_newProfileActionJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 20, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_okNewProfileActionJButton).addContainerGap_0()));
        $!jf_genericProfileActionsJPanel.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(10000, 10000));
        $!jf_genericProfileActionsJList.addListSelectionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2').new.jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1(self));
        $!jf_genericProfileActionsJScrollPane.setViewportView_1($!jf_genericProfileActionsJList);
        $!jf_newActionJButton.setText_1('New');
        $!jf_newActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3').new.jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1(self));
        $!jf_deleteActionJButton.setText_1('Delete');
        $!jf_deleteActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4').new.jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1(self));
        $!jf_saveJButton.setText_1('Save');
        $!jf_saveJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5').new.jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1(self));
        $!jf_blankGenericProfileActionJPanel.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(500, 300));
        my $blankGenericProfileActionJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_blankGenericProfileActionJPanel);
        $!jf_blankGenericProfileActionJPanel.setLayout_1($blankGenericProfileActionJPanelLayout);
        $blankGenericProfileActionJPanelLayout.setHorizontalGroup_1($blankGenericProfileActionJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 500, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $blankGenericProfileActionJPanelLayout.setVerticalGroup_1($blankGenericProfileActionJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 296, JR.c('java::lang::Short').jsget_MAX_VALUE));
        my $genericProfileActionsJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_genericProfileActionsJPanel);
        $!jf_genericProfileActionsJPanel.setLayout_1($genericProfileActionsJPanelLayout);
        $genericProfileActionsJPanelLayout.setHorizontalGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_4($!jf_genericProfileActionsJScrollPane, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 95, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_blankGenericProfileActionJPanel, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)).addGroup_1($genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_1($!jf_newActionJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_deleteActionJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_saveJButton).addContainerGap_0()));
        $genericProfileActionsJPanelLayout.setVerticalGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($genericProfileActionsJPanelLayout.createSequentialGroup_0().addGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_newActionJButton).addComponent_1($!jf_deleteActionJButton).addComponent_1($!jf_saveJButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, False).addComponent_4($!jf_blankGenericProfileActionJPanel, 0, 296, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_genericProfileActionsJScrollPane, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 296, JR.c('java::lang::Short').jsget_MAX_VALUE)).addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($!jf_genericProfileActionsJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 596, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_genericProfileActionsJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 336, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
    }
    method setModel_0() {
        my $defaultListModelHelper = self.getGenericProfileActions_0().getDefaultListModelHelper_0();
        if (($defaultListModelHelper.getListModel_0().getSize_0() > 0)) {
            $!jf_genericProfileActionsJList.setModel_1($defaultListModelHelper.getListModel_0());
        }
    }
    method saveJButtonActionPerformed_1($evt is copy) {
        {
            self.getGenericProfileActions_0().save_0();
            CATCH { default {
                my $jcaughtN73799 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73799, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73799;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'saveJButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN73799);
                }
            } }
        }
    }
    method updateProfileActionUI_1($profileActionNameString is copy) {
        $!jf_blankGenericProfileActionJPanel.removeAll_0();
        if ((($profileActionNameString).defined)) {
            my $genericProfileAction = self.getGenericProfileActions_0().getAction_1($profileActionNameString);
            self.setGenericProfileActionJPanel_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel').new.jinit_GenericProfileActionJPanel_0());
            self.getGenericProfileActionJPanel_0().setGenericProfileAction_1($genericProfileAction);
            self.getGenericProfileActionJPanel_0().updateProfileActionUI_0();
            my $layout = $!jf_blankGenericProfileActionJPanel.getLayout_0();
            $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 395, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4(self.getGenericProfileActionJPanel_0(), JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
            $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 256, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4(self.getGenericProfileActionJPanel_0(), JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
            $!jf_logUtil.putF_3('Setting Configuration Profile Actions JPanel', self, 'genericProfileActionsJListValueChanged');
        }
    }
    method genericProfileActionsJListValueChanged_1($evt is copy) {
        {
            my $profileActionNameString = $!jf_genericProfileActionsJList.getSelectedValue_0();
            self.updateProfileActionUI_1($profileActionNameString);
            CATCH { default {
                my $jcaughtN74667 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74667, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74667;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'genericProfileActionsJListValueChanged', $e);
                } else {
                    JR.throw($jcaughtN74667);
                }
            } }
        }
    }
    method okNewProfileActionJButtonActionPerformed_1($evt is copy) {
        {
            my $newActionName = $!jf_newProfileActionJTextField.getText_0();
            self.getGenericProfileActions_0().add_1($newActionName);
            self.setModel_0();
            $!jf_genericProfileActionsJList.setSelectedValue_2($newActionName, True);
            $!jf_newProfileActionJDialog.setVisible_1(False);
            self.updateProfileActionUI_1($newActionName);
            CATCH { default {
                my $jcaughtN74916 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74916, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74916;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'okNewProfileActionJButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN74916);
                }
            } }
        }
    }
    method deleteActionJButtonActionPerformed_1($evt is copy) {
        {
            my $anyType = $!jf_genericProfileActionsJList.getSelectedValues_0();
            {
                my $index = 0;
                loop (; ($index < $anyType.elems); JR.inc('INT', $index, 1)) {
                my $nextSelectedValueString = $anyType[$index];
                self.getGenericProfileActions_0().remove_1($nextSelectedValueString);
            }
            }
            self.selectFirstElement_0();
            CATCH { default {
                my $jcaughtN75274 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75274, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75274;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'deleteActionJButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN75274);
                }
            } }
        }
    }
    method selectFirstElement_0() {
        self.setModel_0();
        if (($!jf_genericProfileActionsJList.getModel_0().getSize_0() > 0)) {
            $!jf_genericProfileActionsJList.setSelectedValue_2($!jf_genericProfileActionsJList.getModel_0().getElementAt_1(0), True);
            self.updateProfileActionUI_1($!jf_genericProfileActionsJList.getModel_0().getElementAt_1(0));
        } else {
            $!jf_blankGenericProfileActionJPanel.removeAll_0();
            $!jf_blankGenericProfileActionJPanel.repaint_0();
        }
    }
    method getGenericProfileActionJPanel_0() {
        return $!jf_genericProfileActionJPanel;
    }
    method setGenericProfileActionJPanel_1($genericProfileActionJPanel is copy) {
        $!jf_genericProfileActionJPanel = $genericProfileActionJPanel;
    }
    method getGenericProfileActions_0() {
        return $!jf_genericProfileActions;
    }
    method setGenericProfileActions_1($genericProfileActions is copy) {
        $!jf_genericProfileActions = $genericProfileActions;
    }
    method newActionJButtonActionPerformed_1($evt is copy) {
        $!jf_newProfileActionJDialog.setVisible_1(True);
    }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1;
        $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 = True;
    }

    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okNewProfileActionJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 is java::lang::Object does javax::swing::event::ListSelectionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2;
        $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 = True;
    }

    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method valueChanged_1($evt is copy) {
            $!jf_jouter.genericProfileActionsJListValueChanged_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3;
        $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 = True;
    }

    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.newActionJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4;
        $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 = True;
    }

    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.deleteActionJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5;
        $jci_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 = True;
    }

    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.saveJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4);
JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5);

