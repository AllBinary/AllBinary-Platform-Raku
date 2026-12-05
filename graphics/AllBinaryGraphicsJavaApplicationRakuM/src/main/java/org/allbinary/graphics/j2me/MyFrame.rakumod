# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JFrame;
need org::allbinary::gui::dialog::FileJDialogListenerInterface;
need org::allbinary::gui::dialog::HashMapJDialogListenerInterface;
need java::awt::event::KeyListener;
need java::awt::event::WindowAdapter;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need javax::swing::event::ChangeListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::MouseAdapter;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::MouseAdapter;
need java::awt::event::ActionListener;
need java::awt::event::MouseAdapter;
my $jci_MyFrame;
my $jsf_MyFrame__MAXWORKAREAS = 10;
my $jsf_MyFrame__numberOfWorkAreas = 0;
my $jsf_MyFrame__PATH = 'G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication';
my $jsf_MyFrame__SAVE_PATH = Any;
my $jsf_MyFrame__TEMPLATE_EXPORT_PATH = Any;
my $jsf_MyFrame__statusJLabel = Any;
my $jci_MyFrame_MyFrame_Anon_initComponents_1;
my $jci_MyFrame_MyFrame_Anon_initComponents_2;
my $jci_MyFrame_MyFrame_Anon_initComponents_3;
my $jci_MyFrame_MyFrame_Anon_initComponents_4;
my $jci_MyFrame_MyFrame_Anon_initComponents_5;
my $jci_MyFrame_MyFrame_Anon_initComponents_6;
my $jci_MyFrame_MyFrame_Anon_initComponents_7;
my $jci_MyFrame_MyFrame_Anon_initComponents_8;
my $jci_MyFrame_MyFrame_Anon_initComponents_9;
my $jci_MyFrame_MyFrame_Anon_initComponents_10;
my $jci_MyFrame_MyFrame_Anon_initComponents_11;
my $jci_MyFrame_MyFrame_Anon_initComponents_12;
my $jci_MyFrame_MyFrame_Anon_initComponents_13;
my $jci_MyFrame_MyFrame_Anon_initComponents_14;
my $jci_MyFrame_MyFrame_Anon_initComponents_15;
my $jci_MyFrame_MyFrame_Anon_initComponents_16;
my $jci_MyFrame_MyFrame_Anon_initComponents_17;
my $jci_MyFrame_MyFrame_Anon_initComponents_18;
my $jci_MyFrame_MyFrame_Anon_initComponents_19;
my $jci_MyFrame_MyFrame_Anon_initComponents_20;
my $jci_MyFrame_MyFrame_Anon_initComponents_21;
my $jci_MyFrame_MyFrame_Anon_initComponents_22;

class org::allbinary::graphics::j2me::MyFrame is javax::swing::JFrame does org::allbinary::gui::dialog::FileJDialogListenerInterface does org::allbinary::gui::dialog::HashMapJDialogListenerInterface does java::awt::event::KeyListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_guiLog is rw = Any;
    has $.jf_xslHelper is rw = Any;
    has $.jf_JAVA_TEMPLATE is rw = Any;
    has $.jf_SAVEEXTENSION is rw = Any;
    has $.jf_JAVAEXTENSION is rw = Any;
    has $.jf_fileJDialog is rw = Any;
    has $.jf_rotateJDialog is rw = Any;
    has $.jf_animateJButton is rw = Any;
    has $.jf_autoDamageJMenuItem is rw = Any;
    has $.jf_autoExplodeJMenuItem is rw = Any;
    has $.jf_autoGrowJMenuItem is rw = Any;
    has $.jf_autoRotateGenerationJMenuItem is rw = Any;
    has $.jf_autoSheildMenuItem is rw = Any;
    has $.jf_autoShrinkJMenuItem is rw = Any;
    has $.jf_centerJMenuItem is rw = Any;
    has $.jf_copyJMenuItem1 is rw = Any;
    has $.jf_exitJMenuItem is rw = Any;
    has $.jf_explodeAllJMenuItem is rw = Any;
    has $.jf_exportJMenuItem1 is rw = Any;
    has $.jf_fileJMenu is rw = Any;
    has $.jf_frameJMenu is rw = Any;
    has $.jf_generateJMenu is rw = Any;
    has $.jf_insertAfterJMenuItem is rw = Any;
    has $.jf_insertBeforeJMenuItem is rw = Any;
    has $.jf_jButton1 is rw = Any;
    has $.jf_jButton2 is rw = Any;
    has $.jf_jButton3 is rw = Any;
    has $.jf_jButton4 is rw = Any;
    has $.jf_jButton41 is rw = Any;
    has $.jf_jButton5 is rw = Any;
    has $.jf_jMenu1 is rw = Any;
    has $.jf_jMenuItem1 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_jTabbedPane is rw = Any;
    has $.jf_jToolBar1 is rw = Any;
    has $.jf_mainJPanel is rw = Any;
    has $.jf_menuJMenuBar is rw = Any;
    has $.jf_newJMenuItem is rw = Any;
    has $.jf_nextFrameJMenuItem is rw = Any;
    has $.jf_objectJMenu is rw = Any;
    has $.jf_openJButton is rw = Any;
    has $.jf_openJMenuItem is rw = Any;
    has $.jf_playJButton is rw = Any;
    has $.jf_previousFrameJMenuItem is rw = Any;
    has $.jf_removeJMenuItem is rw = Any;
    has $.jf_saveAsJMenuItem is rw = Any;
    has $.jf_saveJButton is rw = Any;
    has $.jf_saveJMenuItem is rw = Any;
    has $.jf_statusJPanel is rw = Any;
    has $.jf_stopJjButton is rw = Any;
    has $.jf_viewJMenu is rw = Any;
    has $.jf_zoomInJMenuItem is rw = Any;
    has $.jf_zoomOutJMenuItem is rw = Any;

    submethod TWEAK() { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; }

    method jclinit() {
        return if $jci_MyFrame;
        $jci_MyFrame = True;
        javax::swing::JFrame.jclinit;
        $jsf_MyFrame__SAVE_PATH = (JR.s($jsf_MyFrame__PATH) ~ JR.s('/save'));
        $jsf_MyFrame__TEMPLATE_EXPORT_PATH = (JR.s($jsf_MyFrame__PATH) ~ JR.s('/templates/export'));
    }
    method jsget_MAXWORKAREAS() is rw { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; $jsf_MyFrame__MAXWORKAREAS }
    method jsget_numberOfWorkAreas() is rw { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; $jsf_MyFrame__numberOfWorkAreas }
    method jsget_PATH() is rw { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; $jsf_MyFrame__PATH }
    method jsget_SAVE_PATH() is rw { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; $jsf_MyFrame__SAVE_PATH }
    method jsget_TEMPLATE_EXPORT_PATH() is rw { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; $jsf_MyFrame__TEMPLATE_EXPORT_PATH }
    method jsget_statusJLabel() is rw { $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit; $jsf_MyFrame__statusJLabel }

    method initFields_MyFrame() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_guiLog = JR.c('org::allbinary::logic::communication::log::GuiLog').getInstance_0();
        $!jf_xslHelper = JR.c('org::allbinary::data::tree::dom::XslHelper').getInstance_0();
        $!jf_JAVA_TEMPLATE = 'svgExport.xsl';
        $!jf_SAVEEXTENSION = '.gxml';
        $!jf_JAVAEXTENSION = '.javax';
        self;
    }
    method jinit_MyFrame_0() {
        self.jinit_JFrame_0();
        self.initFields_MyFrame();
        self.initComponents_0();
        self.setSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(550, 400));
        $!jf_mainJPanel.setSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(550, 400));
        $!jf_jTabbedPane.setSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(550, 400));
        $!jf_fileJDialog = JR.c('org::allbinary::gui::dialog::FileJDialog').new.jinit_FileJDialog_0();
        $!jf_fileJDialog.addFinishedListener_1(self);
        $!jf_rotateJDialog = JR.c('org::allbinary::graphics::j2me::dialog::RotateJDialog').new.jinit_RotateJDialog_2(self, False);
        self;
    }
    method initComponents_0() {
        $!jf_jToolBar1 = JR.c('javax::swing::JToolBar').new.jinit_JToolBar_0();
        $!jf_jButton2 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_saveJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jButton1 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_openJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jButton3 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jButton4 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jButton41 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jButton5 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_animateJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_playJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_stopJjButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jPanel1 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_mainJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_jTabbedPane = JR.c('javax::swing::JTabbedPane').new.jinit_JTabbedPane_0();
        $!jf_statusJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $jsf_MyFrame__statusJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_menuJMenuBar = JR.c('javax::swing::JMenuBar').new.jinit_JMenuBar_0();
        $!jf_fileJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_newJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_openJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_saveJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_saveAsJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_exportJMenuItem1 = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_exitJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_viewJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_zoomInJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_zoomOutJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_objectJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_explodeAllJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_frameJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_previousFrameJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_nextFrameJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_removeJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_copyJMenuItem1 = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_insertAfterJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_insertBeforeJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_generateJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_centerJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_autoDamageJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_autoExplodeJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_autoGrowJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_jMenuItem1 = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_autoRotateGenerationJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_autoSheildMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_autoShrinkJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_jMenu1 = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        self.addWindowListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_1').new.jinit_MyFrame_MyFrame_Anon_initComponents_1_1(self));
        $!jf_jButton2.setText_1('New');
        $!jf_jButton2.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_2').new.jinit_MyFrame_MyFrame_Anon_initComponents_2_1(self));
        $!jf_jToolBar1.add_1($!jf_jButton2);
        $!jf_saveJButton.setText_1('Save');
        $!jf_saveJButton.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_3').new.jinit_MyFrame_MyFrame_Anon_initComponents_3_1(self));
        $!jf_jToolBar1.add_1($!jf_saveJButton);
        $!jf_jButton1.setText_1('Export');
        $!jf_jButton1.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_4').new.jinit_MyFrame_MyFrame_Anon_initComponents_4_1(self));
        $!jf_jToolBar1.add_1($!jf_jButton1);
        $!jf_openJButton.setText_1('Open');
        $!jf_openJButton.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_5').new.jinit_MyFrame_MyFrame_Anon_initComponents_5_1(self));
        $!jf_jToolBar1.add_1($!jf_openJButton);
        $!jf_jButton3.setText_1('Copy');
        $!jf_jToolBar1.add_1($!jf_jButton3);
        $!jf_jButton4.setText_1('Insert Before');
        $!jf_jToolBar1.add_1($!jf_jButton4);
        $!jf_jButton41.setText_1('Insert After');
        $!jf_jToolBar1.add_1($!jf_jButton41);
        $!jf_jButton5.setText_1('Delete');
        $!jf_jToolBar1.add_1($!jf_jButton5);
        $!jf_animateJButton.setText_1('AnimateEdit');
        $!jf_jToolBar1.add_1($!jf_animateJButton);
        $!jf_playJButton.setText_1('Play');
        $!jf_playJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_6').new.jinit_MyFrame_MyFrame_Anon_initComponents_6_1(self));
        $!jf_jToolBar1.add_1($!jf_playJButton);
        $!jf_stopJjButton.setText_1('Stop');
        $!jf_stopJjButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_7').new.jinit_MyFrame_MyFrame_Anon_initComponents_7_1(self));
        $!jf_jToolBar1.add_1($!jf_stopJjButton);
        self.getContentPane_0().add_2($!jf_jToolBar1, JR.c('java::awt::BorderLayout').jsget_NORTH);
        $!jf_jPanel1.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $!jf_mainJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $!jf_jTabbedPane.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(550, 400));
        $!jf_jTabbedPane.addChangeListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_8').new.jinit_MyFrame_MyFrame_Anon_initComponents_8_1(self));
        $!jf_mainJPanel.add_1($!jf_jTabbedPane);
        $!jf_jPanel1.add_1($!jf_mainJPanel);
        self.getContentPane_0().add_2($!jf_jPanel1, JR.c('java::awt::BorderLayout').jsget_CENTER);
        $!jf_statusJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $jsf_MyFrame__statusJLabel.setText_1('Status Bar');
        $!jf_statusJPanel.add_1($jsf_MyFrame__statusJLabel);
        self.getContentPane_0().add_2($!jf_statusJPanel, JR.c('java::awt::BorderLayout').jsget_SOUTH);
        $!jf_fileJMenu.setText_1('File');
        $!jf_fileJMenu.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_9').new.jinit_MyFrame_MyFrame_Anon_initComponents_9_1(self));
        $!jf_newJMenuItem.setText_1('New');
        $!jf_newJMenuItem.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_10').new.jinit_MyFrame_MyFrame_Anon_initComponents_10_1(self));
        $!jf_fileJMenu.add_1($!jf_newJMenuItem);
        $!jf_openJMenuItem.setText_1('Open');
        $!jf_openJMenuItem.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_11').new.jinit_MyFrame_MyFrame_Anon_initComponents_11_1(self));
        $!jf_fileJMenu.add_1($!jf_openJMenuItem);
        $!jf_saveJMenuItem.setText_1('Save');
        $!jf_saveJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_12').new.jinit_MyFrame_MyFrame_Anon_initComponents_12_1(self));
        $!jf_fileJMenu.add_1($!jf_saveJMenuItem);
        $!jf_saveAsJMenuItem.setText_1('SaveAs');
        $!jf_fileJMenu.add_1($!jf_saveAsJMenuItem);
        $!jf_exportJMenuItem1.setText_1('Export');
        $!jf_exportJMenuItem1.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_13').new.jinit_MyFrame_MyFrame_Anon_initComponents_13_1(self));
        $!jf_fileJMenu.add_1($!jf_exportJMenuItem1);
        $!jf_exitJMenuItem.setText_1('Exit');
        $!jf_exitJMenuItem.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_14').new.jinit_MyFrame_MyFrame_Anon_initComponents_14_1(self));
        $!jf_fileJMenu.add_1($!jf_exitJMenuItem);
        $!jf_menuJMenuBar.add_1($!jf_fileJMenu);
        $!jf_viewJMenu.setText_1('View');
        $!jf_zoomInJMenuItem.setText_1('Zoom In');
        $!jf_zoomInJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_15').new.jinit_MyFrame_MyFrame_Anon_initComponents_15_1(self));
        $!jf_viewJMenu.add_1($!jf_zoomInJMenuItem);
        $!jf_zoomOutJMenuItem.setText_1('Zoom Out');
        $!jf_zoomOutJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_16').new.jinit_MyFrame_MyFrame_Anon_initComponents_16_1(self));
        $!jf_viewJMenu.add_1($!jf_zoomOutJMenuItem);
        $!jf_menuJMenuBar.add_1($!jf_viewJMenu);
        $!jf_objectJMenu.setText_1('Objects');
        $!jf_explodeAllJMenuItem.setText_1('Explode All');
        $!jf_explodeAllJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_17').new.jinit_MyFrame_MyFrame_Anon_initComponents_17_1(self));
        $!jf_objectJMenu.add_1($!jf_explodeAllJMenuItem);
        $!jf_menuJMenuBar.add_1($!jf_objectJMenu);
        $!jf_frameJMenu.setText_1('Frame');
        $!jf_frameJMenu.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_18').new.jinit_MyFrame_MyFrame_Anon_initComponents_18_1(self));
        $!jf_previousFrameJMenuItem.setText_1('Previous');
        $!jf_frameJMenu.add_1($!jf_previousFrameJMenuItem);
        $!jf_nextFrameJMenuItem.setText_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT);
        $!jf_frameJMenu.add_1($!jf_nextFrameJMenuItem);
        $!jf_removeJMenuItem.setText_1('Remove');
        $!jf_frameJMenu.add_1($!jf_removeJMenuItem);
        $!jf_copyJMenuItem1.setText_1('Copy');
        $!jf_frameJMenu.add_1($!jf_copyJMenuItem1);
        $!jf_insertAfterJMenuItem.setText_1('Ins After');
        $!jf_frameJMenu.add_1($!jf_insertAfterJMenuItem);
        $!jf_insertBeforeJMenuItem.setText_1('Ins Before');
        $!jf_frameJMenu.add_1($!jf_insertBeforeJMenuItem);
        $!jf_menuJMenuBar.add_1($!jf_frameJMenu);
        $!jf_generateJMenu.setText_1('Generate');
        $!jf_centerJMenuItem.setText_1('Center');
        $!jf_centerJMenuItem.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_19').new.jinit_MyFrame_MyFrame_Anon_initComponents_19_1(self));
        $!jf_generateJMenu.add_1($!jf_centerJMenuItem);
        $!jf_autoDamageJMenuItem.setText_1('Damage');
        $!jf_generateJMenu.add_1($!jf_autoDamageJMenuItem);
        $!jf_autoExplodeJMenuItem.setText_1('Explode');
        $!jf_autoExplodeJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_20').new.jinit_MyFrame_MyFrame_Anon_initComponents_20_1(self));
        $!jf_generateJMenu.add_1($!jf_autoExplodeJMenuItem);
        $!jf_autoGrowJMenuItem.setText_1('Grow');
        $!jf_generateJMenu.add_1($!jf_autoGrowJMenuItem);
        $!jf_jMenuItem1.setText_1('Mirror');
        $!jf_jMenuItem1.addActionListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_21').new.jinit_MyFrame_MyFrame_Anon_initComponents_21_1(self));
        $!jf_generateJMenu.add_1($!jf_jMenuItem1);
        $!jf_autoRotateGenerationJMenuItem.setText_1('Rotate');
        $!jf_autoRotateGenerationJMenuItem.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_22').new.jinit_MyFrame_MyFrame_Anon_initComponents_22_1(self));
        $!jf_generateJMenu.add_1($!jf_autoRotateGenerationJMenuItem);
        $!jf_autoSheildMenuItem.setText_1('Shield');
        $!jf_generateJMenu.add_1($!jf_autoSheildMenuItem);
        $!jf_autoShrinkJMenuItem.setText_1('Shrink');
        $!jf_generateJMenu.add_1($!jf_autoShrinkJMenuItem);
        $!jf_menuJMenuBar.add_1($!jf_generateJMenu);
        $!jf_jMenu1.setText_1('Help');
        $!jf_menuJMenuBar.add_1($!jf_jMenu1);
        self.setJMenuBar_1($!jf_menuJMenuBar);
        self.pack_0();
    }
    method explodeAllJMenuItemMousePressed_1($evt is copy) {
        {
            JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_EXPLODE, Any)));
            CATCH { default {
                my $jcaughtN88288 = JR.caught($_);
                if (JR.instanceOf($jcaughtN88288, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN88288;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'explodeAllJMenuItemMousePressed', $e);
                } else {
                    JR.throw($jcaughtN88288);
                }
            } }
        }
    }
    method autoExplodeJMenuItemMousePressed_1($evt is copy) {
        {
            JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_AUTOEXPLODE, Any)));
            CATCH { default {
                my $jcaughtN88541 = JR.caught($_);
                if (JR.instanceOf($jcaughtN88541, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN88541;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'autoExplodeJMenuItemMousePressed', $e);
                } else {
                    JR.throw($jcaughtN88541);
                }
            } }
        }
    }
    method stopJjButtonMousePressed_1($evt is copy) {
        self.getSelectedWorkArea_0().stop_0();
    }
    method playJButtonMousePressed_1($evt is copy) {
        self.getSelectedWorkArea_0().play_0();
    }
    method autoRotateGenerationJMenuItemMousePressed_1($evt is copy) {
        $!jf_rotateJDialog.setVisible_1(True);
    }
    method zoomOutJMenuItemMousePressed_1($evt is copy) {
        self.getSelectedWorkArea_0().changeZoom_1(JR.i32(-1));
    }
    method zoomInJMenuItemMousePressed_1($evt is copy) {
        self.getSelectedWorkArea_0().changeZoom_1(1);
    }
    method openJMenuItemActionPerformed_1($evt is copy) {
        self.openGraphics_0();
    }
    method exportJMenuItem1ActionPerformed_1($evt is copy) {
        self.export_0();
    }
    method saveJMenuItemMousePressed_1($evt is copy) {
        self.save_0();
    }
    method jTabbedPaneStateChanged_1($evt is copy) {
        self.updateSelectedWorkArea_0();
    }
    method frameJMenuActionPerformed_1($evt is copy) {
    }
    method exitJMenuItemActionPerformed_1($evt is copy) {
        JR.c('java::lang::System').exit_1(0);
    }
    method newJMenuItemActionPerformed_1($evt is copy) {
        self.newGraphics_0();
    }
    method fileJMenuActionPerformed_1($evt is copy) {
    }
    method exitForm_1($evt is copy) {
        JR.c('java::lang::System').exit_1(0);
    }
    method openJButtonActionPerformed_1($evt is copy) {
        self.openGraphics_0();
    }
    method jButton2ActionPerformed_1($evt is copy) {
        self.newGraphics_0();
    }
    method centerJMenuItemActionPerformed_1($evt is copy) {
        {
            JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').fire_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent').new.jinit_MyCanvasEvent_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource').new.jinit_MyCanvasEventSource_2(JR.c('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService').jsget_CENTER, Any)));
            CATCH { default {
                my $jcaughtN90108 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90108, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90108;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'centerJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN90108);
                }
            } }
        }
    }
    method saveJButtonActionPerformed_1($evt is copy) {
        self.save_0();
    }
    method jButton1ActionPerformed_1($evt is copy) {
        self.export_0();
    }
    method jMenuItem1ActionPerformed_1($evt is copy) {
        {
            self.getSelectedWorkArea_0().autoMirror_0();
            CATCH { default {
                my $jcaughtN90483 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90483, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90483;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'centerJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN90483);
                }
            } }
        }
    }
    method onFiles_1($files is copy) {
        {
            $!jf_logUtil.putF_3((JR.s('Reading: ') ~ JR.str($files)), self, 'onFiles');
            {
                my $index = 0;
                loop (; ($index < $files.elems); JR.inc('INT', $index, 1)) {
                my $document = JR.c('org::allbinary::dom::DomHelper').getInstance_0().createDocument_1($files[$index]);
                my $workAreaJPanel = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel').new.jinit_WorkAreaJPanel_2(JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaDom').new.jinit_WorkAreaDom_1($document), self.getSize_0());
                $workAreaJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
                self.add_1($workAreaJPanel);
            }
            }
            $!jf_fileJDialog.setVisible_1(False);
            CATCH { default {
                my $jcaughtN90661 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90661, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90661;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'onFiles', $e);
                } else {
                    JR.throw($jcaughtN90661);
                }
            } }
        }
    }
    method newGraphics_0() {
        {
            my $newName = (JR.s('graphic') ~ JR.str($jsf_MyFrame__numberOfWorkAreas));
            my $dim = self.getSize_0();
            my $newDialog = JR.c('org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog').new.jinit_NewWorkAreaJDialog_4(self, False, $dim, $newName);
            CATCH { default {
                my $jcaughtN91213 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91213, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91213;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_MENUEVENT)) {
                $!jf_guiLog.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'newJMenuItemActionPerformed', $e);
            }
                } else {
                    JR.throw($jcaughtN91213);
                }
            } }
        }
    }
    method openGraphics_0() {
        {
            $!jf_logUtil.putF_3('Starting', self, 'openImageJMenuItemActionPerformed');
            $!jf_fileJDialog.setVisible_1(True);
            CATCH { default {
                my $jcaughtN91541 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91541, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91541;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_MENUEVENT)) {
                $!jf_guiLog.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'open', $e);
            }
                } else {
                    JR.throw($jcaughtN91541);
                }
            } }
        }
    }
    method export_0() {
        {
            my $workAreaJPanel = $!jf_jTabbedPane.getSelectedComponent_0();
            my $file = JR.c('java::io::File').new.jinit_File_1((JR.s((JR.s((JR.s($jsf_MyFrame__SAVE_PATH) ~ JR.s('/'))) ~ JR.s($workAreaJPanel.getName_0()))) ~ JR.s($!jf_JAVAEXTENSION)));
            my $document = $workAreaJPanel.toDocument_0();
            $!jf_logUtil.putF_3((JR.s('Export: ') ~ JR.s(JR.c('org::allbinary::dom::DomHelper').getInstance_0().toString_1($document))), self, 'exportJMenuItem1ActionPerformed');
            $!jf_xslHelper.export_3($file, (JR.s((JR.s($jsf_MyFrame__TEMPLATE_EXPORT_PATH) ~ JR.s('/'))) ~ JR.s($!jf_JAVA_TEMPLATE)), $document);
            CATCH { default {
                my $jcaughtN91781 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91781, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91781;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_MENUEVENT)) {
                $!jf_guiLog.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'export', $e);
            }
                } else {
                    JR.throw($jcaughtN91781);
                }
            } }
        }
    }
    method save_0() {
        {
            my $workAreaJPanel = $!jf_jTabbedPane.getSelectedComponent_0();
            JR.c('org::allbinary::dom::DomHelper').getInstance_0().save_2(JR.c('java::io::File').new.jinit_File_1((JR.s((JR.s((JR.s($jsf_MyFrame__SAVE_PATH) ~ JR.s('/'))) ~ JR.s($workAreaJPanel.getName_0()))) ~ JR.s($!jf_SAVEEXTENSION))), $workAreaJPanel.toDocument_0());
            CATCH { default {
                my $jcaughtN92314 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92314, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92314;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_MENUEVENT)) {
                $!jf_guiLog.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_SAVE, $e);
            }
                } else {
                    JR.throw($jcaughtN92314);
                }
            } }
        }
    }
    method onHashMap_1($hashMap is copy) {
        my $angleIncrementInteger = $hashMap.get_1(JR.c('java::lang::Integer').valueOf_1(0));
        my $totalRotationInteger = $hashMap.get_1(JR.c('java::lang::Integer').valueOf_1(1));
        self.getSelectedWorkArea_0().autoRotate_2($angleIncrementInteger.intValue_0(), $totalRotationInteger.intValue_0());
    }
    method getSelectedWorkArea_0() {
        return $!jf_jTabbedPane.getSelectedComponent_0();
    }
    method updateSelectedWorkArea_0() {
        my $numberOfTabs = $!jf_jTabbedPane.getTabCount_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfTabs); JR.inc('INT', $index, 1)) {
            my $workAreaJPanel = $!jf_jTabbedPane.getComponentAt_1($index);
            $workAreaJPanel.deselect_0();
        }
        }
        my $workAreaJPanel = $!jf_jTabbedPane.getSelectedComponent_0();
        if ((($workAreaJPanel).defined)) {
            $workAreaJPanel.select_0();
        }
    }
    method add_1($newCanvasInterface is copy) {
        {
            JR.inc('INT', $jsf_MyFrame__numberOfWorkAreas, 1);
            if (($jsf_MyFrame__numberOfWorkAreas == $jsf_MyFrame__MAXWORKAREAS)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_0());
            }
            $!jf_jTabbedPane.addTab_2($newCanvasInterface.getName_0(), $newCanvasInterface);
            $!jf_jTabbedPane.setSelectedComponent_1($newCanvasInterface);
            my $animationThread = JR.c('java::lang::Thread').new.jinit_Thread_1($newCanvasInterface);
            $animationThread.start_0();
            self.updateSelectedWorkArea_0();
            CATCH { default {
                my $jcaughtN93355 = JR.caught($_);
                if (JR.instanceOf($jcaughtN93355, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN93355;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_GRAPHICSCREATION)) {
                $!jf_guiLog.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'addNewCanvas', $e);
            }
                } else {
                    JR.throw($jcaughtN93355);
                }
            } }
        }
    }
    method keyPressed_1($keyEvent is copy) {
        self.getSelectedWorkArea_0().keyPressed_1($keyEvent);
    }
    method keyReleased_1($keyEvent is copy) {
    }
    method keyTyped_1($keyEvent is copy) {
    }
    method main_1($args is copy) {
        $jci_MyFrame or org::allbinary::graphics::j2me::MyFrame.jclinit;
        {
            JR.c('org::allbinary::math::AngleFactory').getInstance_0();
            JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().init_0();
            JR.c('org::allbinary::graphics::j2me::MyFrame').new.jinit_MyFrame_0().show_0();
            CATCH { default {
                my $jcaughtN94008 = JR.caught($_);
                if (JR.instanceOf($jcaughtN94008, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN94008;
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.put_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EXCEPTION, Any, 'main', $e);
                } else {
                    JR.throw($jcaughtN94008);
                }
            } }
        }
    }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_1 is java::awt::event::WindowAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_1 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_1;
        $jci_MyFrame_MyFrame_Anon_initComponents_1 = True;
        java::awt::event::WindowAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_1() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_WindowAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method windowClosing_1($evt is copy) {
            $!jf_jouter.exitForm_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_2 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_2;
        $jci_MyFrame_MyFrame_Anon_initComponents_2 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_2() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButton2ActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_3 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_3;
        $jci_MyFrame_MyFrame_Anon_initComponents_3 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_3() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.saveJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_4 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_4;
        $jci_MyFrame_MyFrame_Anon_initComponents_4 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_4() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButton1ActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_5 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_5;
        $jci_MyFrame_MyFrame_Anon_initComponents_5 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_5() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.openJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_6 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_6 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_6;
        $jci_MyFrame_MyFrame_Anon_initComponents_6 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_6() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.playJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_7 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_7 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_7;
        $jci_MyFrame_MyFrame_Anon_initComponents_7 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_7() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.stopJjButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_8 is java::lang::Object does javax::swing::event::ChangeListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_8 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_8;
        $jci_MyFrame_MyFrame_Anon_initComponents_8 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_8() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method stateChanged_1($evt is copy) {
            $!jf_jouter.jTabbedPaneStateChanged_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_9 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_9 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_9.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_9;
        $jci_MyFrame_MyFrame_Anon_initComponents_9 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_9() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_9_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_9();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.fileJMenuActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_10 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_10 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_10.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_10;
        $jci_MyFrame_MyFrame_Anon_initComponents_10 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_10() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_10_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_10();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.newJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_11 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_11 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_11.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_11;
        $jci_MyFrame_MyFrame_Anon_initComponents_11 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_11() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_11_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_11();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.openJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_12 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_12 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_12.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_12;
        $jci_MyFrame_MyFrame_Anon_initComponents_12 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_12() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_12_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_12();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.saveJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_13 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_13 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_13.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_13;
        $jci_MyFrame_MyFrame_Anon_initComponents_13 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_13() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_13_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_13();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.exportJMenuItem1ActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_14 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_14 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_14.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_14;
        $jci_MyFrame_MyFrame_Anon_initComponents_14 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_14() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_14_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_14();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.exitJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_15 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_15 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_15.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_15;
        $jci_MyFrame_MyFrame_Anon_initComponents_15 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_15() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_15_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_15();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.zoomInJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_16 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_16 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_16.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_16;
        $jci_MyFrame_MyFrame_Anon_initComponents_16 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_16() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_16_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_16();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.zoomOutJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_17 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_17 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_17.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_17;
        $jci_MyFrame_MyFrame_Anon_initComponents_17 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_17() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_17_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_17();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.explodeAllJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_18 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_18 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_18.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_18;
        $jci_MyFrame_MyFrame_Anon_initComponents_18 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_18() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_18_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_18();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.frameJMenuActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_19 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_19 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_19.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_19;
        $jci_MyFrame_MyFrame_Anon_initComponents_19 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_19() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_19_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_19();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.centerJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_20 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_20 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_20.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_20;
        $jci_MyFrame_MyFrame_Anon_initComponents_20 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_20() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_20_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_20();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.autoExplodeJMenuItemMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_21 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_21 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_21.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_21;
        $jci_MyFrame_MyFrame_Anon_initComponents_21 = True;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_21() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_21_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_21();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jMenuItem1ActionPerformed_1($evt);
        }
}

class org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_22 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MyFrame_MyFrame_Anon_initComponents_22 or org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_22.jclinit; }

    method jclinit() {
        return if $jci_MyFrame_MyFrame_Anon_initComponents_22;
        $jci_MyFrame_MyFrame_Anon_initComponents_22 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_MyFrame_MyFrame_Anon_initComponents_22() {
        self;
    }
        method jinit_MyFrame_MyFrame_Anon_initComponents_22_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_MyFrame_MyFrame_Anon_initComponents_22();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.autoRotateGenerationJMenuItemMousePressed_1($evt);
        }
}


JR.register('org::allbinary::graphics::j2me::MyFrame', org::allbinary::graphics::j2me::MyFrame);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_1', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_1);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_2', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_2);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_3', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_3);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_4', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_4);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_5', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_5);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_6', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_6);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_7', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_7);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_8', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_8);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_9', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_9);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_10', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_10);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_11', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_11);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_12', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_12);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_13', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_13);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_14', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_14);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_15', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_15);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_16', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_16);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_17', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_17);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_18', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_18);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_19', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_19);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_20', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_20);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_21', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_21);
JR.register('org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_22', org::allbinary::graphics::j2me::MyFrame_MyFrame_Anon_initComponents_22);

