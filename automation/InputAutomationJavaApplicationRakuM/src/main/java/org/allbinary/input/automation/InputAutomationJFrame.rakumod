# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JFrame;
need bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener;
need bundle::input::automation::robot::InputAutomationRobotChangeListener;
need javax::help::event::HelpSetListener;
need java::awt::event::WindowFocusListener;
need java::awt::event::FocusAdapter;
need javax::swing::event::ListSelectionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need org::allbinary::thread::ARunnable;
my $jci_InputAutomationJFrame;
my $jsf_InputAutomationJFrame__INPUTAUTOMATION_JFRAME = Any;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12;
my $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1;

class org::allbinary::input::automation::InputAutomationJFrame is javax::swing::JFrame does bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener does bundle::input::automation::robot::InputAutomationRobotChangeListener does javax::help::event::HelpSetListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_inputAutomationModuleConfigurations is rw = Any;
    has $.jf_inputAutomationModuleFactory is rw = Any;
    has $.jf_inputAutomationModuleInterface is rw = Any;
    has $.jf_runnableInterface is rw = Any;
    has $.jf_thread is rw = Any;
    has $.jf_helpSet is rw = Any;
    has $.jf_uri is rw = Any;
    has $.jf_aboutJMenuItem is rw = Any;
    has $.jf_automationModuleConfigurationJPanel is rw = Any;
    has $.jf_gameRobotJTabbedPane is rw = Any;
    has $.jf_helpJMenuItem is rw = Any;
    has $.jf_inputAutomationModuleJList is rw = Any;
    has $.jf_inputAutomationModuleJPanel is rw = Any;
    has $.jf_jScrollPane1 is rw = Any;
    has $.jf_mainJMenuBar is rw = Any;
    has $.jf_modulesJMenuItem is rw = Any;
    has $.jf_noModuleSelectedJDialog is rw = Any;
    has $.jf_noModuleSelectedJLabel is rw = Any;
    has $.jf_optionsJMenu is rw = Any;
    has $.jf_processingJMenu is rw = Any;
    has $.jf_startJMenuItem is rw = Any;
    has $.jf_stopJMenuItem is rw = Any;
    has $.jf_stopOnFocusJCheckBoxMenuItem is rw = Any;
    has $.jf_subscriptionJMenuItem is rw = Any;
    has $.jf_toolsJMenu is rw = Any;
    has $.jf_updatesJMenuItem is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame or org::allbinary::input::automation::InputAutomationJFrame.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame;
        $jci_InputAutomationJFrame = True;
        javax::swing::JFrame.jclinit;
    }
    method jsget_INPUTAUTOMATION_JFRAME() is rw { $jci_InputAutomationJFrame or org::allbinary::input::automation::InputAutomationJFrame.jclinit; $jsf_InputAutomationJFrame__INPUTAUTOMATION_JFRAME }

    method initFields_InputAutomationJFrame() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_inputAutomationModuleConfigurations = JR.c('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations').new.jinit_InputAutomationModuleConfigurations_0();
        $!jf_uri = JR.c('java::net::URI').new.jinit_URI_1('http://geocities.com/allbinary/');
        self;
    }
    method jinit_InputAutomationJFrame_0() {
        self.jinit_JFrame_0();
        self.initFields_InputAutomationJFrame();
        self.initComponents_0();
        my $url = JR.getClass(self).getResource_1('/help/Help.hs');
        $!jf_logUtil.putF_3((JR.s('URL: ') ~ JR.str($url)), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_helpSet = JR.c('org::allbinary::logic::java::help::JavaHelpUtil').getInstance_0().getHelpSet_1($url);
        $url = JR.getClass(self).getResource_1('/resources/allbinaryicon8bit.jpg');
        my $imageIcon = JR.c('javax::swing::ImageIcon').new.jinit_ImageIcon_1($url);
        self.setIconImage_1($imageIcon.getImage_0());
        self.init_0();
        self;
    }
    method helpSetAdded_1($helpSetEvent is copy) {
        $!jf_helpSet.add_1($helpSetEvent.getHelpSet_0());
    }
    method helpSetRemoved_1($helpSetEvent is copy) {
        $!jf_helpSet.remove_1($helpSetEvent.getHelpSet_0());
    }
    method init_0() {
        my $inputAutomationConfigurationFactory = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory').getInstance_0();
        $inputAutomationConfigurationFactory.init_1(JR.c('org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory').getInstance_0());
        my $inputAutomationModuleConfigurationList = $inputAutomationConfigurationFactory.jf_inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0();
        if ((!($inputAutomationModuleConfigurationList).defined)) {
        } else {
            $!jf_inputAutomationModuleConfigurations = JR.c('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations').new.jinit_InputAutomationModuleConfigurations_1($inputAutomationModuleConfigurationList);
        }
        $!jf_inputAutomationModuleFactory = JR.c('org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory').new.jinit_InputAutomationModuleFactoryFactory_2($!jf_inputAutomationModuleConfigurations, self);
        (JR.c('org::allbinary::gui::swing::workers::JListSwingWorker').new.jinit_JListSwingWorker_2($!jf_inputAutomationModuleJList, $!jf_inputAutomationModuleFactory.getListModel_0())).execute_0();
        $!jf_gameRobotJTabbedPane.setEnabledAt_2(1, False);
        $!jf_gameRobotJTabbedPane.setSelectedIndex_1(0);
    }
    method initComponents_0() {
        $!jf_noModuleSelectedJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_noModuleSelectedJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_gameRobotJTabbedPane = JR.c('javax::swing::JTabbedPane').new.jinit_JTabbedPane_0();
        $!jf_inputAutomationModuleJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_jScrollPane1 = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_inputAutomationModuleJList = JR.c('javax::swing::JList').new.jinit_JList_0();
        $!jf_automationModuleConfigurationJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_mainJMenuBar = JR.c('javax::swing::JMenuBar').new.jinit_JMenuBar_0();
        $!jf_processingJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_startJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_stopJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_optionsJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_stopOnFocusJCheckBoxMenuItem = JR.c('javax::swing::JCheckBoxMenuItem').new.jinit_JCheckBoxMenuItem_0();
        $!jf_toolsJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_helpJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_updatesJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_subscriptionJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_modulesJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_aboutJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_noModuleSelectedJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(200, 100));
        $!jf_noModuleSelectedJLabel.setText_1('Please Select A Module');
        my $noModuleSelectedJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_noModuleSelectedJDialog.getContentPane_0());
        $!jf_noModuleSelectedJDialog.getContentPane_0().setLayout_1($noModuleSelectedJDialogLayout);
        $noModuleSelectedJDialogLayout.setHorizontalGroup_1($noModuleSelectedJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($noModuleSelectedJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_noModuleSelectedJLabel).addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $noModuleSelectedJDialogLayout.setVerticalGroup_1($noModuleSelectedJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_5($!jf_noModuleSelectedJLabel, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 48, JR.c('java::lang::Short').jsget_MAX_VALUE));
        self.setDefaultCloseOperation_1(JR.c('javax::swing::WindowConstants').jsget_EXIT_ON_CLOSE);
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(325, 215));
        self.setResizable_1(False);
        self.addWindowFocusListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1(self));
        self.addFocusListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1(self));
        $!jf_gameRobotJTabbedPane.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(320, 200));
        $!jf_inputAutomationModuleJList.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(200, 0));
        $!jf_inputAutomationModuleJList.addListSelectionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1(self));
        $!jf_jScrollPane1.setViewportView_1($!jf_inputAutomationModuleJList);
        my $inputAutomationModuleJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_inputAutomationModuleJPanel);
        $!jf_inputAutomationModuleJPanel.setLayout_1($inputAutomationModuleJPanelLayout);
        $inputAutomationModuleJPanelLayout.setHorizontalGroup_1($inputAutomationModuleJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4($!jf_jScrollPane1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 199, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addContainerGap_2(367, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $inputAutomationModuleJPanelLayout.setVerticalGroup_1($inputAutomationModuleJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4($!jf_jScrollPane1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 330, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $!jf_gameRobotJTabbedPane.addTab_2('Modules', $!jf_inputAutomationModuleJPanel);
        my $automationModuleConfigurationJPanelLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_automationModuleConfigurationJPanel);
        $!jf_automationModuleConfigurationJPanel.setLayout_1($automationModuleConfigurationJPanelLayout);
        $automationModuleConfigurationJPanelLayout.setHorizontalGroup_1($automationModuleConfigurationJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 566, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $automationModuleConfigurationJPanelLayout.setVerticalGroup_1($automationModuleConfigurationJPanelLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 334, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $!jf_gameRobotJTabbedPane.addTab_2('Configuration', $!jf_automationModuleConfigurationJPanel);
        $!jf_processingJMenu.setText_1('Processing');
        $!jf_processingJMenu.setToolTipText_1('Set module processing state');
        $!jf_startJMenuItem.setText_1($!jf_commonStrings.jf_START);
        $!jf_startJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1(self));
        $!jf_processingJMenu.add_1($!jf_startJMenuItem);
        $!jf_stopJMenuItem.setText_1('Stop');
        $!jf_stopJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1(self));
        $!jf_processingJMenu.add_1($!jf_stopJMenuItem);
        $!jf_mainJMenuBar.add_1($!jf_processingJMenu);
        $!jf_optionsJMenu.setText_1('Options');
        $!jf_optionsJMenu.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1(self));
        $!jf_stopOnFocusJCheckBoxMenuItem.setSelected_1(True);
        $!jf_stopOnFocusJCheckBoxMenuItem.setEnabled_1(False);
        $!jf_stopOnFocusJCheckBoxMenuItem.setLabel_1('Stop Module On Focus');
        $!jf_stopOnFocusJCheckBoxMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1(self));
        $!jf_optionsJMenu.add_1($!jf_stopOnFocusJCheckBoxMenuItem);
        $!jf_mainJMenuBar.add_1($!jf_optionsJMenu);
        $!jf_toolsJMenu.setText_1('Help');
        $!jf_helpJMenuItem.setText_1('Help');
        $!jf_helpJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1(self));
        $!jf_toolsJMenu.add_1($!jf_helpJMenuItem);
        $!jf_updatesJMenuItem.setText_1('Updates');
        $!jf_updatesJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1(self));
        $!jf_toolsJMenu.add_1($!jf_updatesJMenuItem);
        $!jf_subscriptionJMenuItem.setText_1('Subscription');
        $!jf_subscriptionJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1(self));
        $!jf_toolsJMenu.add_1($!jf_subscriptionJMenuItem);
        $!jf_modulesJMenuItem.setText_1('Module Manager');
        $!jf_modulesJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1(self));
        $!jf_toolsJMenu.add_1($!jf_modulesJMenuItem);
        $!jf_aboutJMenuItem.setText_1('About');
        $!jf_aboutJMenuItem.addActionListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1(self));
        $!jf_toolsJMenu.add_1($!jf_aboutJMenuItem);
        $!jf_mainJMenuBar.add_1($!jf_toolsJMenu);
        self.setJMenuBar_1($!jf_mainJMenuBar);
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self.getContentPane_0());
        self.getContentPane_0().setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_5($!jf_gameRobotJTabbedPane, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 571, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_5($!jf_gameRobotJTabbedPane, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 359, JR.c('java::lang::Short').jsget_MAX_VALUE));
        self.pack_0();
    }
    method subscriptionJMenuItemActionPerformed_1($evt is copy) {
        {
            JR.c('java::awt::Desktop').getDesktop_0().browse_1($!jf_uri);
            CATCH { default {
                my $jcaughtN90425 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90425, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90425;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'subscriptionJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN90425);
                }
            } }
        }
    }
    method updatesJMenuItemActionPerformed_1($evt is copy) {
        {
            JR.c('java::awt::Desktop').getDesktop_0().browse_1($!jf_uri);
            CATCH { default {
                my $jcaughtN90636 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90636, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90636;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'updatesJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN90636);
                }
            } }
        }
    }
    method aboutJMenuItemActionPerformed_1($evt is copy) {
        my $textJDialog = JR.c('org::allbinary::gui::dialog::BasicTextJDialog').new.jinit_BasicTextJDialog_1('Copyright (c) 2002-2007 AllBinary');
        $textJDialog.setVisible_1(True);
        $textJDialog.setLocationRelativeTo_1(self);
    }
    method modulesJMenuItemActionPerformed_1($evt is copy) {
        {
            JR.c('org::allbinary::input::automation::osgi::DesktopBundle').new.jinit_DesktopBundle_0().start_0();
            CATCH { default {
                my $jcaughtN91013 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91013, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91013;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'modulesJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN91013);
                }
            } }
        }
    }
    method helpJMenuItemActionPerformed_1($evt is copy) {
        JR.c('org::allbinary::logic::java::help::JavaHelpUtil').getInstance_0().show_1($!jf_helpSet);
    }
    method stopOnFocusJCheckBoxMenuItemActionPerformed_1($evt is copy) {
    }
    method optionsJMenuActionPerformed_1($evt is copy) {
    }
    method formWindowLostFocus_1($evt is copy) {
        $!jf_logUtil.putF_3('Nothing', self, 'focusLost');
    }
    method formWindowGainedFocus_1($evt is copy) {
        if ($!jf_stopOnFocusJCheckBoxMenuItem.isSelected_0()) {
            $!jf_logUtil.putF_3('Stopping', self, 'focusGained');
            if ((($!jf_runnableInterface).defined)) {
                $!jf_runnableInterface.setRunning_1(False);
            }
        }
    }
    method formFocusLost_1($evt is copy) {
    }
    method formFocusGained_1($evt is copy) {
    }
    method inputAutomationModuleJListValueChanged_1($evt is copy) {
        {
            my $gameAutomationRobotModuleNameString = $!jf_inputAutomationModuleJList.getSelectedValue_0();
            if ((($gameAutomationRobotModuleNameString).defined)) {
                $!jf_inputAutomationModuleInterface = $!jf_inputAutomationModuleFactory.getInstance_1($gameAutomationRobotModuleNameString);
                self.getAutomationModuleConfigurationJPanel_0().removeAll_0();
                my $layout = self.getAutomationModuleConfigurationJPanel_0().getLayout_0();
                $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 395, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_inputAutomationModuleInterface.getConfigurationJPanel_0(), JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
                $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 256, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_inputAutomationModuleInterface.getConfigurationJPanel_0(), JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE));
                $!jf_gameRobotJTabbedPane.setEnabledAt_2(1, True);
                $!jf_logUtil.putF_3((JR.s((JR.s('Setting Module: ') ~ JR.s($gameAutomationRobotModuleNameString))) ~ JR.s(' and Configuration JPanel')), self, 'gameAutomationRobotModuleJListValueChanged');
            } else {
                $!jf_logUtil.putF_3('Module name was null', self, 'gameAutomationRobotModuleJListValueChanged');
                $!jf_gameRobotJTabbedPane.setEnabledAt_2(1, False);
            }
            CATCH { default {
                my $jcaughtN91849 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91849, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91849;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'gameAutomationRobotModuleJListValueChanged', $e);
                } else {
                    JR.throw($jcaughtN91849);
                }
            } }
        }
    }
    method stopJMenuItemActionPerformed_1($evt is copy) {
        if ((($!jf_runnableInterface).defined)) {
            $!jf_runnableInterface.setRunning_1(False);
        } else {
            $!jf_noModuleSelectedJDialog.setVisible_1(True);
            $!jf_noModuleSelectedJDialog.setLocationRelativeTo_1(self);
        }
    }
    method startJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'startJMenuItemActionPerformed');
            if ((($!jf_inputAutomationModuleInterface).defined)) {
                $!jf_runnableInterface = $!jf_inputAutomationModuleInterface.getInstance_0();
                if ((($!jf_runnableInterface).defined)) {
                    $!jf_thread = JR.c('java::lang::Thread').new.jinit_Thread_1($!jf_runnableInterface);
                    $!jf_thread.setPriority_1(JR.i32(JR.c('java::lang::Thread').jsget_MIN_PRIORITY + 1));
                    $!jf_thread.start_0();
                } else {
                    $!jf_logUtil.putF_3('Runnnable was null', self, 'startJMenuItemActionPerformed');
                    $!jf_noModuleSelectedJDialog.setVisible_1(True);
                    $!jf_noModuleSelectedJDialog.setLocationRelativeTo_1(self);
                }
            } else {
                $!jf_logUtil.putF_3('InputAutomationModuleInterface was null', self, 'startJMenuItemActionPerformed');
                $!jf_noModuleSelectedJDialog.setVisible_1(True);
                $!jf_noModuleSelectedJDialog.setLocationRelativeTo_1(self);
            }
            CATCH { default {
                my $jcaughtN92956 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92956, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92956;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'startJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN92956);
                }
            } }
        }
    }
    method getInstance_0() {
        $jci_InputAutomationJFrame or org::allbinary::input::automation::InputAutomationJFrame.jclinit;
        return $jsf_InputAutomationJFrame__INPUTAUTOMATION_JFRAME;
    }
    method destroy_0() {
        $jci_InputAutomationJFrame or org::allbinary::input::automation::InputAutomationJFrame.jclinit;
        $jsf_InputAutomationJFrame__INPUTAUTOMATION_JFRAME.setVisible_1(False);
    }
    method create_1($inputAutomationBundleActivatorListenerInterface is copy) {
        $jci_InputAutomationJFrame or org::allbinary::input::automation::InputAutomationJFrame.jclinit;
        JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0();
        my $appUrlGlobals = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
        $appUrlGlobals.setWebappPath_1('G:/mnt/bc/mydev/work_automation/automation/run/');
        JR.c('org::allbinary::globals::URLGLOBALS').init_1($appUrlGlobals);
        JR.c('org::allbinary::logic::system::loader::WebappClassLoaderInfo').setLoader_1(JR.getClass($appUrlGlobals).getClassLoader_0());
        JR.c('java::awt::EventQueue').invokeLater_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1').new.jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1($inputAutomationBundleActivatorListenerInterface));
    }
    method main_1($args is copy) {
        $jci_InputAutomationJFrame or org::allbinary::input::automation::InputAutomationJFrame.jclinit;
        JR.c('org::allbinary::input::automation::InputAutomationJFrame').create_1(Any);
    }
    method getAutomationModuleConfigurationJPanel_0() {
        return $!jf_automationModuleConfigurationJPanel;
    }
    method setAutomationModuleConfigurationJPanel_1($automationModuleConfigurationJPanel is copy) {
        $!jf_automationModuleConfigurationJPanel = $automationModuleConfigurationJPanel;
    }
    multi method onAdd_1($inputAutomationRobotChangeEvent is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent')) }) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'onAdd');
            JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().add_1($inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0());
            CATCH { default {
                my $jcaughtN94234 = JR.caught($_);
                if (JR.instanceOf($jcaughtN94234, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN94234;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'onAdd', $e);
                } else {
                    JR.throw($jcaughtN94234);
                }
            } }
        }
    }
    multi method onRemove_1($inputAutomationRobotChangeEvent is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent')) }) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'onRemove');
            JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().add_1($inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0());
            CATCH { default {
                my $jcaughtN94495 = JR.caught($_);
                if (JR.instanceOf($jcaughtN94495, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN94495;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'onRemove', $e);
                } else {
                    JR.throw($jcaughtN94495);
                }
            } }
        }
    }
    multi method onAdd_1($inputAutomationConfigurationChangeEvent is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent')) }) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'onAdd');
            $!jf_inputAutomationModuleConfigurations.add_1($inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0());
            self.init_0();
            CATCH { default {
                my $jcaughtN94756 = JR.caught($_);
                if (JR.instanceOf($jcaughtN94756, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN94756;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'onAdd', $e);
                } else {
                    JR.throw($jcaughtN94756);
                }
            } }
        }
    }
    multi method onRemove_1($inputAutomationConfigurationChangeEvent is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent')) }) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'onRemove');
            my $inputAutomationConfiguration = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory').getInstance_0().jf_inputAutomationConfiguration;
            my $inputAutomationModuleConfigurationList = $inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0();
            if ((!($inputAutomationModuleConfigurationList).defined)) {
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.putF_3((JR.s('inputAutomationModuleConfigurationList: ') ~ JR.str($inputAutomationModuleConfigurationList)), self, $commonStrings.jf_INIT);
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
            }
            my $inputAutomationModuleConfigurations = JR.c('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations').new.jinit_InputAutomationModuleConfigurations_1($inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0());
            $inputAutomationModuleConfigurations.remove_1($inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0());
            self.init_0();
            CATCH { default {
                my $jcaughtN95023 = JR.caught($_);
                if (JR.instanceOf($jcaughtN95023, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN95023;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'onRemove', $e);
                } else {
                    JR.throw($jcaughtN95023);
                }
            } }
        }
    }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 is java::lang::Object does java::awt::event::WindowFocusListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method windowGainedFocus_1($evt is copy) {
            $!jf_jouter.formWindowGainedFocus_1($evt);
        }
        method windowLostFocus_1($evt is copy) {
            $!jf_jouter.formWindowLostFocus_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 is java::awt::event::FocusAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 = True;
        java::awt::event::FocusAdapter.jclinit;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_FocusAdapter_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method focusGained_1($evt is copy) {
            $!jf_jouter.formFocusGained_1($evt);
        }
        method focusLost_1($evt is copy) {
            $!jf_jouter.formFocusLost_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 is java::lang::Object does javax::swing::event::ListSelectionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method valueChanged_1($evt is copy) {
            $!jf_jouter.inputAutomationModuleJListValueChanged_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.startJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.stopJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.optionsJMenuActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.stopOnFocusJCheckBoxMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.helpJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.updatesJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.subscriptionJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.modulesJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 = True;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.aboutJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 is org::allbinary::thread::ARunnable {
    has $.jf_inputAutomationBundleActivatorListenerInterface is rw = Any;

    submethod TWEAK() { $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 or org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1;
        $jci_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1() {
        self;
    }
        method jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1($inputAutomationBundleActivatorListenerInterface is copy) {
            self.jinit_ARunnable_0();
            self.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1();
            $!jf_inputAutomationBundleActivatorListenerInterface = $inputAutomationBundleActivatorListenerInterface;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            {
                $logUtil.putF_3('Running', self, $commonStrings.jf_RUN);
                JR.c('org::allbinary::input::automation::InputAutomationJFrame').jsget_INPUTAUTOMATION_JFRAME = JR.c('org::allbinary::input::automation::InputAutomationJFrame').new.jinit_InputAutomationJFrame_0();
                JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().addListener_1(JR.c('org::allbinary::input::automation::InputAutomationJFrame').getInstance_0());
                if ((($!jf_inputAutomationBundleActivatorListenerInterface).defined)) {
                    $!jf_inputAutomationBundleActivatorListenerInterface.registerAsService_0();
                    $!jf_inputAutomationBundleActivatorListenerInterface.useServices_0();
                }
                JR.c('org::allbinary::input::automation::InputAutomationJFrame').jsget_INPUTAUTOMATION_JFRAME.setVisible_1(True);
                CATCH { default {
                    my $jcaughtN98755 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN98755, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN98755;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN98755);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::input::automation::InputAutomationJFrame', org::allbinary::input::automation::InputAutomationJFrame);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12);
JR.register('org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1', org::allbinary::input::automation::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1);

