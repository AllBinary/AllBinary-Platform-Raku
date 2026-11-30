# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface;
need java::awt::event::ActionListener;
need javax::swing::event::ListSelectionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_GenericModuleConfigurationJPanel;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7;
my $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8;

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel is javax::swing::JPanel does org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_genericProfiles is rw = Any;
    has $.jf_selectedGenericProfile is rw = Any;
    has $.jf_blankGenericProfileActionsJPanel is rw = Any;
    has $.jf_buttonGroup2 is rw = Any;
    has $.jf_captureComparisonJCheckBox is rw = Any;
    has $.jf_captureMotionAnalysisJCheckBox is rw = Any;
    has $.jf_deleteProfileJButton is rw = Any;
    has $.jf_genericJTabbedPane is rw = Any;
    has $.jf_genericProfilesJList is rw = Any;
    has $.jf_genericProfilesJPanel is rw = Any;
    has $.jf_genericProfilesJScrollPane is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLabel3 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_newProfileJButton is rw = Any;
    has $.jf_newProfileJDialog is rw = Any;
    has $.jf_newProfileNameJLabel is rw = Any;
    has $.jf_newProfileNameJTextField is rw = Any;
    has $.jf_okNewProfileJButton is rw = Any;
    has $.jf_savedCaptureJRadioButton is rw = Any;
    has $.jf_screenCaptureJRadioButton is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel;
        $jci_GenericModuleConfigurationJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_GenericModuleConfigurationJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_GenericModuleConfigurationJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_GenericModuleConfigurationJPanel();
        self.initComponents_0();
        self.setGenericProfiles_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles').new.jinit_GenericProfiles_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles').jsget_DEFAULT_FILE));
        self.selectFirstElement_0();
        self;
    }
    method initComponents_0() {
        $!jf_newProfileJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_okNewProfileJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_newProfileNameJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_newProfileNameJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_buttonGroup2 = JR.c('javax::swing::ButtonGroup').new.jinit_ButtonGroup_0();
        $!jf_genericJTabbedPane = JR.c('javax::swing::JTabbedPane').new.jinit_JTabbedPane_0();
        $!jf_genericProfilesJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_genericProfilesJScrollPane = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_genericProfilesJList = JR.c('javax::swing::JList').new.jinit_JList_0();
        $!jf_newProfileJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_deleteProfileJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jPanel1 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_screenCaptureJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_savedCaptureJRadioButton = JR.c('javax::swing::JRadioButton').new.jinit_JRadioButton_0();
        $!jf_captureMotionAnalysisJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_captureComparisonJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_jLabel3 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_blankGenericProfileActionsJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_newProfileJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(250, 150));
        $!jf_newProfileJDialog.setResizable_1(False);
        $!jf_okNewProfileJButton.setText_1('Ok');
        $!jf_okNewProfileJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1(self));
        $!jf_newProfileNameJLabel.setText_1('New Profile Name');
        my $newProfileJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_newProfileJDialog.getContentPane_0());
        $!jf_newProfileJDialog.getContentPane_0().setLayout_1($newProfileJDialogLayout);
        $newProfileJDialogLayout.setHorizontalGroup_1($newProfileJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGroup_1($newProfileJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1($!jf_newProfileNameJLabel)).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(30, 30, 30).addComponent_4($!jf_newProfileNameJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 180, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(100, 100, 100).addComponent_1($!jf_okNewProfileJButton))).addContainerGap_2(35, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $newProfileJDialogLayout.setVerticalGroup_1($newProfileJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(10, 10, 10).addComponent_1($!jf_newProfileNameJLabel).addGap_3(16, 16, 16).addComponent_4($!jf_newProfileNameJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addGap_3(20, 20, 20).addComponent_1($!jf_okNewProfileJButton)));
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(400, 300));
        self.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(700, 700));
        $!jf_genericJTabbedPane.setToolTipText_1($!jf_stringUtil.jf_EMPTY_STRING);
        $!jf_genericJTabbedPane.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(800, 600));
        $!jf_genericProfilesJPanel.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(400, 300));
        $!jf_genericProfilesJPanel.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(0, 0));
        $!jf_genericProfilesJList.addListSelectionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1(self));
        $!jf_genericProfilesJScrollPane.setViewportView_1($!jf_genericProfilesJList);
        $!jf_newProfileJButton.setText_1('New');
        $!jf_newProfileJButton.setToolTipText_1('Creates a new profile');
        $!jf_newProfileJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1(self));
        $!jf_deleteProfileJButton.setText_1('Delete');
        $!jf_deleteProfileJButton.setToolTipText_1('Deletes the selected profile');
        $!jf_deleteProfileJButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1(self));
        $!jf_jPanel1.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(1000, 100));
        $!jf_screenCaptureJRadioButton.setText_1('Screen Captures');
        $!jf_screenCaptureJRadioButton.setToolTipText_1('Records the screen into memory for logical processing');
        $!jf_screenCaptureJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_screenCaptureJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_screenCaptureJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1(self));
        $!jf_jLabel1.setText_1('Profile Options');
        $!jf_jLabel2.setText_1('Process From:');
        $!jf_savedCaptureJRadioButton.setText_1('Saved Images');
        $!jf_savedCaptureJRadioButton.setToolTipText_1('Loads images from files for logical processing.  Usually for debugging your profile actions');
        $!jf_savedCaptureJRadioButton.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_savedCaptureJRadioButton.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_savedCaptureJRadioButton.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1(self));
        $!jf_captureMotionAnalysisJCheckBox.setText_1('Motion Analysis');
        $!jf_captureMotionAnalysisJCheckBox.setToolTipText_1('Uses image comparison and contraints to locate moving objects');
        $!jf_captureMotionAnalysisJCheckBox.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_captureMotionAnalysisJCheckBox.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_captureMotionAnalysisJCheckBox.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1(self));
        $!jf_captureComparisonJCheckBox.setText_1('Comparison');
        $!jf_captureComparisonJCheckBox.setToolTipText_1('Compares the last two input images for multi image logic');
        $!jf_captureComparisonJCheckBox.setBorder_1(JR.c('javax::swing::BorderFactory').createEmptyBorder_4(0, 0, 0, 0));
        $!jf_captureComparisonJCheckBox.setMargin_1(JR.c('java::awt::Insets').new.jinit_Insets_4(0, 0, 0, 0));
        $!jf_captureComparisonJCheckBox.addActionListener_1(JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8').new.jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1(self));
        $!jf_jLabel3.setText_1('Image Processing:');
        $!jf_jLabel3.setToolTipText_1('Turns on/off various extended image processing');
        my $jPanel1Layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel1);
        $!jf_jPanel1.setLayout_1($jPanel1Layout);
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_screenCaptureJRadioButton).addComponent_1($!jf_jLabel1).addComponent_1($!jf_jLabel2).addComponent_1($!jf_savedCaptureJRadioButton).addComponent_1($!jf_captureMotionAnalysisJCheckBox).addComponent_1($!jf_captureComparisonJCheckBox).addComponent_1($!jf_jLabel3)).addContainerGap_2(22, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel2).addGap_3(7, 7, 7).addComponent_1($!jf_screenCaptureJRadioButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_savedCaptureJRadioButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel3).addGap_3(7, 7, 7).addComponent_1($!jf_captureComparisonJCheckBox).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_captureMotionAnalysisJCheckBox).addContainerGap_2(106, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        my $genericProfilesJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_genericProfilesJPanel);
        $!jf_genericProfilesJPanel.setLayout_1($genericProfilesJPanelLayout);
        $genericProfilesJPanelLayout.setHorizontalGroup_1($genericProfilesJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1($genericProfilesJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_1($!jf_newProfileJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_deleteProfileJButton)).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_4($!jf_genericProfilesJScrollPane, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 119, JR.c('java::lang::Short').jsget_MAX_VALUE))).addContainerGap_0()));
        $genericProfilesJPanelLayout.setVerticalGroup_1($genericProfilesJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1($genericProfilesJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_newProfileJButton).addComponent_1($!jf_deleteProfileJButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($genericProfilesJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 246, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_genericProfilesJScrollPane, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 246, JR.c('java::lang::Short').jsget_MAX_VALUE))));
        $!jf_genericJTabbedPane.addTab_2('Profiles', $!jf_genericProfilesJPanel);
        my $blankGenericProfileActionsJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_blankGenericProfileActionsJPanel);
        $!jf_blankGenericProfileActionsJPanel.setLayout_1($blankGenericProfileActionsJPanelLayout);
        $blankGenericProfileActionsJPanelLayout.setHorizontalGroup_1($blankGenericProfileActionsJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 395, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $blankGenericProfileActionsJPanelLayout.setVerticalGroup_1($blankGenericProfileActionsJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 275, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $!jf_genericJTabbedPane.addTab_2('Actions', $!jf_blankGenericProfileActionsJPanel);
        self.add_1($!jf_genericJTabbedPane);
    }
    method savedCaptureJRadioButtonActionPerformed_1($evt is copy) {
        {
            if ($!jf_savedCaptureJRadioButton.isSelected_0()) {
                $!jf_logUtil.putF_3('Selected', self, 'savedCaptureJRadioButtonActionPerformed');
                self.getSelectedGenericProfile_0().add_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SAVED_CAPTURE);
                self.getSelectedGenericProfile_0().remove_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SCREEN_CAPTURE);
                $!jf_screenCaptureJRadioButton.setSelected_1(False);
                self.getGenericProfiles_0().save_0();
            }
            CATCH { default {
                my $jcaughtN77198 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77198, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77198;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'savedCaptureJRadioButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN77198);
                }
            } }
        }
    }
    method screenCaptureJRadioButtonActionPerformed_1($evt is copy) {
        {
            if ($!jf_screenCaptureJRadioButton.isSelected_0()) {
                $!jf_logUtil.putF_3('Selected', self, 'screenCaptureJRadioButtonActionPerformed');
                self.getSelectedGenericProfile_0().add_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SCREEN_CAPTURE);
                self.getSelectedGenericProfile_0().remove_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SAVED_CAPTURE);
                $!jf_savedCaptureJRadioButton.setSelected_1(False);
                self.getGenericProfiles_0().save_0();
            }
            CATCH { default {
                my $jcaughtN77571 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77571, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77571;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'screenCaptureJRadioButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN77571);
                }
            } }
        }
    }
    method captureMotionAnalysisJCheckBoxActionPerformed_1($evt is copy) {
        {
            if ($!jf_captureMotionAnalysisJCheckBox.isSelected_0()) {
                self.getSelectedGenericProfile_0().add_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_MOTION);
            } else {
                self.getSelectedGenericProfile_0().remove_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_MOTION);
            }
            self.getGenericProfiles_0().save_0();
            CATCH { default {
                my $jcaughtN77944 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77944, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77944;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'captureComparisonJCheckBoxActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN77944);
                }
            } }
        }
    }
    method captureComparisonJCheckBoxActionPerformed_1($evt is copy) {
        {
            if ($!jf_captureComparisonJCheckBox.isSelected_0()) {
                self.getSelectedGenericProfile_0().add_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_COMPARISON);
            } else {
                self.getSelectedGenericProfile_0().remove_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_COMPARISON);
            }
            self.getGenericProfiles_0().save_0();
            CATCH { default {
                my $jcaughtN78257 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78257, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78257;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'captureComparisonJCheckBoxActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN78257);
                }
            } }
        }
    }
    method updateProfileUI_1($profileNameString is copy) {
        self.getBlankGenericProfileActionsJPanel_0().removeAll_0();
        if ((($profileNameString).defined)) {
            my $genericProfileActionsJPanel = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel').new.jinit_GenericProfileActionsJPanel_0();
            self.setSelectedGenericProfile_1(self.getGenericProfiles_0().get_1($profileNameString));
            self.getSelectedGenericProfile_0().setGenericProfileActions_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions').new.jinit_GenericProfileActions_2($genericProfileActionsJPanel, $profileNameString));
            $genericProfileActionsJPanel.setGenericProfileActions_1(self.getSelectedGenericProfile_0().getGenericProfileActions_0());
            $genericProfileActionsJPanel.selectFirstElement_0();
            my $layout = self.getBlankGenericProfileActionsJPanel_0().getLayout_0();
            $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 395, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($genericProfileActionsJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
            $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 256, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($genericProfileActionsJPanel, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
            self.updateProfileOptions_0();
            $!jf_logUtil.putF_3('Setting Configuration Profile JPanel', self, 'updateProfileUI');
        } else {
            $!jf_logUtil.putF_3('Null Configuration Profile', self, 'updateProfileUI');
        }
    }
    method selectFirstElement_0() {
        $!jf_genericProfilesJList.setModel_1(self.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0());
        if (($!jf_genericProfilesJList.getModel_0().getSize_0() > 0)) {
            $!jf_genericProfilesJList.setSelectedValue_2($!jf_genericProfilesJList.getModel_0().getElementAt_1(0), True);
            self.updateProfileUI_1($!jf_genericProfilesJList.getModel_0().getElementAt_1(0));
        }
    }
    method updateProfileOptions_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'updateProfileOptions');
        my $genericProfile = self.getSelectedGenericProfile_0();
        my $vector = $genericProfile.getGenericProfileDataWorkerTypeVector_0();
        $!jf_screenCaptureJRadioButton.setSelected_1(False);
        $!jf_savedCaptureJRadioButton.setSelected_1(False);
        $!jf_captureComparisonJCheckBox.setSelected_1(False);
        $!jf_captureMotionAnalysisJCheckBox.setSelected_1(False);
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $genericProfileDataWorkerType = $vector.get_1($index);
            $!jf_logUtil.putF_3((JR.s((JR.s($genericProfile.getName_0()) ~ JR.s(' has GenericProfileDataWorkerType: '))) ~ JR.s($genericProfileDataWorkerType.toString_0())), self, 'updateProfileOptions');
            if ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SCREEN_CAPTURE))) {
                $!jf_logUtil.putF_3('Screen Capture Selected', self, 'updateProfileOptions');
                $!jf_screenCaptureJRadioButton.setSelected_1(True);
            } elsif ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SAVED_CAPTURE))) {
                $!jf_logUtil.putF_3('Saved Capture Selected', self, 'updateProfileOptions');
                $!jf_savedCaptureJRadioButton.setSelected_1(True);
            } elsif ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_COMPARISON))) {
                $!jf_logUtil.putF_3('Checking Comparison Box', self, 'updateProfileOptions');
                $!jf_captureComparisonJCheckBox.setSelected_1(True);
            } elsif ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_MOTION))) {
                $!jf_logUtil.putF_3('Checking Motion Box', self, 'updateProfileOptions');
                $!jf_captureMotionAnalysisJCheckBox.setSelected_1(True);
            }
        }
        }
        if (((!$!jf_screenCaptureJRadioButton.isSelected_0()) && (!$!jf_savedCaptureJRadioButton.isSelected_0()))) {
            $!jf_screenCaptureJRadioButton.setSelected_1(True);
            self.getSelectedGenericProfile_0().add_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SCREEN_CAPTURE);
        }
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, 'updateProfileOptions');
    }
    method getBlankGenericProfileActionsJPanel_0() {
        return $!jf_blankGenericProfileActionsJPanel;
    }
    method setBlankGenericProfileActionsJPanel_1($blankGenericProfileActionsJPanel is copy) {
        $!jf_blankGenericProfileActionsJPanel = $blankGenericProfileActionsJPanel;
    }
    method getGenericProfiles_0() {
        return $!jf_genericProfiles;
    }
    method setGenericProfiles_1($genericProfiles is copy) {
        $!jf_genericProfiles = $genericProfiles;
    }
    method getSelectedGenericProfile_0() {
        return $!jf_selectedGenericProfile;
    }
    method setSelectedGenericProfile_1($selectedGenericProfile is copy) {
        $!jf_selectedGenericProfile = $selectedGenericProfile;
    }
    method genericProfilesJListValueChanged_1($evt is copy) {
        {
            my $profileNameString = $!jf_genericProfilesJList.getSelectedValue_0();
            self.updateProfileUI_1($profileNameString);
            CATCH { default {
                my $jcaughtN81176 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81176, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81176;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'genericProfilesJListValueChanged', $e);
                } else {
                    JR.throw($jcaughtN81176);
                }
            } }
        }
    }
    method deleteProfileJButtonActionPerformed_1($evt is copy) {
        {
            my $anyType = $!jf_genericProfilesJList.getSelectedValues_0();
            {
                my $index = 0;
                loop (; ($index < $anyType.elems); JR.inc('INT', $index, 1)) {
                my $nextSelectedValueString = $anyType[$index];
                self.getGenericProfiles_0().remove_1($nextSelectedValueString);
            }
            }
            self.selectFirstElement_0();
            CATCH { default {
                my $jcaughtN81425 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81425, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81425;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'deleteProfileJButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN81425);
                }
            } }
        }
    }
    method okNewProfileJButtonActionPerformed_1($evt is copy) {
        {
            my $newProfileName = $!jf_newProfileNameJTextField.getText_0();
            self.getGenericProfiles_0().add_1($newProfileName);
            $!jf_genericProfilesJList.setModel_1(self.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0());
            $!jf_genericProfilesJList.setSelectedValue_2($newProfileName, True);
            $!jf_newProfileJDialog.setVisible_1(False);
            self.updateProfileUI_1($newProfileName);
            CATCH { default {
                my $jcaughtN81835 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81835, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81835;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'okNewProfileJButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN81835);
                }
            } }
        }
    }
    method newProfileJButtonActionPerformed_1($evt is copy) {
        $!jf_newProfileJDialog.setVisible_1(True);
    }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okNewProfileJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 is java::lang::Object does javax::swing::event::ListSelectionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method valueChanged_1($evt is copy) {
            $!jf_jouter.genericProfilesJListValueChanged_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.newProfileJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.deleteProfileJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.screenCaptureJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.savedCaptureJRadioButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.captureMotionAnalysisJCheckBoxActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 or org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8;
        $jci_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 = True;
    }

    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8() {
        self;
    }
        method jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.captureComparisonJCheckBoxActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7);
JR.register('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8', org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8);

