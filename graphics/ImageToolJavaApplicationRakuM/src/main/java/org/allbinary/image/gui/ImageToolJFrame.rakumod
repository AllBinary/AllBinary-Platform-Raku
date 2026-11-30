# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JFrame;
need org::allbinary::gui::dialog::FileJDialogListenerInterface;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::util::Comparator;
my $jci_ImageToolJFrame;
my $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = Any;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14;
my $jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1;

class org::allbinary::image::gui::ImageToolJFrame is javax::swing::JFrame does org::allbinary::gui::dialog::FileJDialogListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_fileJDialog is rw = Any;
    has $.jf_imageProcessorInput is rw = Any;
    has $.jf_analysisActionJDialog is rw = Any;
    has $.jf_analyzeJMenuItem is rw = Any;
    has $.jf_blueJLabel is rw = Any;
    has $.jf_colorRangeJLabel is rw = Any;
    has $.jf_createStripImageJMenuItem is rw = Any;
    has $.jf_fileJMenu is rw = Any;
    has $.jf_generateSpriteSplitterMenuItem is rw = Any;
    has $.jf_generateRotationMenuItem is rw = Any;
    has $.jf_generateMirrorSpriteMenuItem is rw = Any;
    has $.jf_generateRotationSpriteJMenuItem is rw = Any;
    has $.jf_greenJLabel is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_mainJMenuBar is rw = Any;
    has $.jf_maxBlueJTextField is rw = Any;
    has $.jf_maxGreenJTextField is rw = Any;
    has $.jf_maxJLabel is rw = Any;
    has $.jf_maxRedJTextField is rw = Any;
    has $.jf_minBlueJTextField is rw = Any;
    has $.jf_minGreenJTextField is rw = Any;
    has $.jf_minJLabel is rw = Any;
    has $.jf_minRedJTextField is rw = Any;
    has $.jf_mirrorJMenuItem is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_openImageJMenuItem is rw = Any;
    has $.jf_processingJMenu is rw = Any;
    has $.jf_redJLabel is rw = Any;
    has $.jf_scaleImagesJMenuItem is rw = Any;
    has $.jf_canvasImagesJMenuItem is rw = Any;
    has $.jf_createIconImagesJMenuItem is rw = Any;
    has $.jf_titleJLabel is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame or org::allbinary::image::gui::ImageToolJFrame.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame;
        $jci_ImageToolJFrame = True;
        javax::swing::JFrame.jclinit;
    }
    method jsget_imageProcessorInputCompositeInterface() is rw { $jci_ImageToolJFrame or org::allbinary::image::gui::ImageToolJFrame.jclinit; $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface }

    method initFields_ImageToolJFrame() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ImageToolJFrame_0() {
        self.jinit_JFrame_0();
        self.initFields_ImageToolJFrame();
        self.initComponents_0();
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        self.setSize_2(640, 480);
        self.getMaxRedJTextField_0().setText_1('255');
        self.getMaxGreenJTextField_0().setText_1('255');
        self.getMaxBlueJTextField_0().setText_1('255');
        self.getMinRedJTextField_0().setText_1($commonPhoneStrings.jf_ZERO);
        self.getMinGreenJTextField_0().setText_1($commonPhoneStrings.jf_ZERO);
        self.getMinBlueJTextField_0().setText_1($commonPhoneStrings.jf_ZERO);
        $!jf_fileJDialog = JR.c('org::allbinary::gui::dialog::FileJDialog').new.jinit_FileJDialog_0();
        $!jf_fileJDialog.addFinishedListener_1(self);
        self;
    }
    method initComponents_0() {
        $!jf_analysisActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_colorRangeJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_redJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_minJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_maxJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_greenJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_blueJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_minRedJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_maxRedJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_maxGreenJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_minBlueJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_maxBlueJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_okJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_minGreenJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jPanel1 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_mainJMenuBar = JR.c('javax::swing::JMenuBar').new.jinit_JMenuBar_0();
        $!jf_fileJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_openImageJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_processingJMenu = JR.c('javax::swing::JMenu').new.jinit_JMenu_0();
        $!jf_analyzeJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_generateSpriteSplitterMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_generateRotationMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_generateMirrorSpriteMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_generateRotationSpriteJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_createStripImageJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_mirrorJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_scaleImagesJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_canvasImagesJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_createIconImagesJMenuItem = JR.c('javax::swing::JMenuItem').new.jinit_JMenuItem_0();
        $!jf_analysisActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(350, 250));
        $!jf_titleJLabel.setText_1('              Color At Action Options            ');
        $!jf_colorRangeJLabel.setText_1('Color Range');
        $!jf_redJLabel.setText_1('Red:');
        $!jf_minJLabel.setText_1('Minimum');
        $!jf_maxJLabel.setText_1('Maximum');
        $!jf_greenJLabel.setText_1('Green:');
        $!jf_blueJLabel.setText_1('Blue:');
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1(self));
        my $analysisActionJDialogLayout = JR.c('org::allbinary::image::gui::GroupLayout').new.jinit_GroupLayout_1($!jf_analysisActionJDialog.getContentPane_0());
        $!jf_analysisActionJDialog.getContentPane_0().setLayout_1($analysisActionJDialogLayout);
        $analysisActionJDialogLayout.setHorizontalGroup_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($analysisActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($analysisActionJDialogLayout.createSequentialGroup_0().add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($!jf_blueJLabel).add_1($!jf_greenJLabel).add_1($!jf_redJLabel).add_1($!jf_colorRangeJLabel)).add_3(29, 29, 29).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_5(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING, $!jf_minJLabel, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, 58, JR.c('java::lang::Short').jsget_MAX_VALUE).add_1($analysisActionJDialogLayout.createParallelGroup_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING, False).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $!jf_minBlueJTextField).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $!jf_minGreenJTextField).add_5(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $!jf_minRedJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, 42, JR.c('java::lang::Short').jsget_MAX_VALUE).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $!jf_okJButton))).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $analysisActionJDialogLayout.createSequentialGroup_0().add_1($analysisActionJDialogLayout.createParallelGroup_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING, False).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $!jf_maxRedJTextField).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $analysisActionJDialogLayout.createSequentialGroup_0().add_3(1, 1, 1).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($!jf_maxBlueJTextField).add_4($!jf_maxGreenJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, 43, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE)))).addPreferredGap_3(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED, 17, JR.c('java::lang::Short').jsget_MAX_VALUE)).add_5(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING, $!jf_maxJLabel, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, 61, JR.c('java::lang::Short').jsget_MAX_VALUE)).addContainerGap_0()).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING, $analysisActionJDialogLayout.createSequentialGroup_0().add_1($!jf_titleJLabel).add_3(25, 25, 25)))));
        $analysisActionJDialogLayout.setVerticalGroup_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($analysisActionJDialogLayout.createSequentialGroup_0().add_1($!jf_titleJLabel).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_BASELINE).add_1($!jf_minJLabel).add_1($!jf_colorRangeJLabel).add_1($!jf_maxJLabel)).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING).add_1($!jf_redJLabel).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_BASELINE).add_4($!jf_minRedJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).add_4($!jf_maxRedJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE))).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING).add_1($!jf_greenJLabel).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_BASELINE).add_4($!jf_minGreenJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).add_4($!jf_maxGreenJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE))).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING).add_1($!jf_blueJLabel).add_1($analysisActionJDialogLayout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_BASELINE).add_4($!jf_minBlueJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).add_4($!jf_maxBlueJTextField, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE))).add_3(16, 16, 16).add_1($!jf_okJButton).addContainerGap_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        self.setDefaultCloseOperation_1(JR.c('javax::swing::WindowConstants').jsget_EXIT_ON_CLOSE);
        self.getContentPane_0().setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        $!jf_jPanel1.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 0));
        self.getContentPane_0().add_1($!jf_jPanel1);
        $!jf_fileJMenu.setText_1('File');
        $!jf_fileJMenu.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1(self));
        $!jf_openImageJMenuItem.setText_1('Open');
        $!jf_openImageJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1(self));
        $!jf_fileJMenu.add_1($!jf_openImageJMenuItem);
        $!jf_mainJMenuBar.add_1($!jf_fileJMenu);
        $!jf_processingJMenu.setText_1('Processing');
        $!jf_processingJMenu.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1(self));
        $!jf_analyzeJMenuItem.setText_1('Image Analyze');
        $!jf_analyzeJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1(self));
        $!jf_processingJMenu.add_1($!jf_analyzeJMenuItem);
        $!jf_generateMirrorSpriteMenuItem.setText_1('Mirror Sprite Generator');
        $!jf_generateMirrorSpriteMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1(self));
        $!jf_processingJMenu.add_1($!jf_generateMirrorSpriteMenuItem);
        $!jf_generateRotationSpriteJMenuItem.setText_1('Rotation Sprite Generator');
        $!jf_generateRotationSpriteJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1(self));
        $!jf_processingJMenu.add_1($!jf_generateRotationSpriteJMenuItem);
        $!jf_generateSpriteSplitterMenuItem.setText_1('Sprite Splitter Generator');
        $!jf_generateSpriteSplitterMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1(self));
        $!jf_processingJMenu.add_1($!jf_generateSpriteSplitterMenuItem);
        $!jf_generateRotationMenuItem.setText_1('Rotate Image Generator');
        $!jf_generateRotationMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1(self));
        $!jf_processingJMenu.add_1($!jf_generateRotationMenuItem);
        $!jf_createStripImageJMenuItem.setText_1('Multi Image Unifier');
        $!jf_createStripImageJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1(self));
        $!jf_processingJMenu.add_1($!jf_createStripImageJMenuItem);
        $!jf_mirrorJMenuItem.setText_1('Mirror Image(s)');
        $!jf_mirrorJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1(self));
        $!jf_processingJMenu.add_1($!jf_mirrorJMenuItem);
        $!jf_scaleImagesJMenuItem.setText_1('Scale Image(s)');
        $!jf_scaleImagesJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1(self));
        $!jf_processingJMenu.add_1($!jf_scaleImagesJMenuItem);
        $!jf_canvasImagesJMenuItem.setText_1('Canvas Image(s)');
        $!jf_canvasImagesJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1(self));
        $!jf_processingJMenu.add_1($!jf_canvasImagesJMenuItem);
        $!jf_createIconImagesJMenuItem.setText_1('Create Icon Image(s)');
        $!jf_createIconImagesJMenuItem.addActionListener_1(JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1(self));
        $!jf_processingJMenu.add_1($!jf_createIconImagesJMenuItem);
        $!jf_mainJMenuBar.add_1($!jf_processingJMenu);
        self.setJMenuBar_1($!jf_mainJMenuBar);
        self.pack_0();
    }
    method createStripImageJMenuItemActionPerformed_1($evt is copy) {
        {
            my $imageUnifierJPanel = JR.c('org::allbinary::image::gui::ImageUnifierJPanel').new.jinit_ImageUnifierJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($imageUnifierJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $imageUnifierJPanel;
            CATCH { default {
                my $jcaughtN79258 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79258, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79258;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'createStripImageJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN79258);
                }
            } }
        }
    }
    method okJButtonActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'okJButtonActionPerformed');
            my $imageAnalysisResultsArray = JR.c('org::allbinary::media::image::analysis::ImageAnalysis').getInstance_0().process_2($!jf_imageProcessorInput.getBufferedImageArray_0(), self.getColorRangeInterface_0());
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1(JR.c('org::allbinary::image::gui::ImageAnalysisResultsJPanel').new.jinit_ImageAnalysisResultsJPanel_1($imageAnalysisResultsArray));
            $!jf_jPanel1.updateUI_0();
            $!jf_analysisActionJDialog.setVisible_1(False);
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = Any;
            CATCH { default {
                my $jcaughtN79593 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79593, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79593;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'okJButtonActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN79593);
                }
            } }
        }
    }
    method processingJMenuActionPerformed_1($evt is copy) {
    }
    method openImageJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'openImageJMenuItemActionPerformed');
            $!jf_fileJDialog.setVisible_1(True);
            CATCH { default {
                my $jcaughtN80107 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80107, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80107;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'openImageJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN80107);
                }
            } }
        }
    }
    method onFiles_1($files is copy) {
        {
            $!jf_logUtil.putF_3((JR.s((JR.s('Reading ') ~ JR.str($files.elems))) ~ JR.s(' files.')), self, 'onFiles');
            JR.c('java::util::Arrays').sort_2($files, JR.c('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1').new.jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0());
            my $bufferedImageArray = JR.newArray($files.elems, Any);
            {
                my $index = 0;
                loop (; ($index < $files.elems); JR.inc('INT', $index, 1)) {
                $bufferedImageArray[$index] = JR.c('javax::imageio::ImageIO').read_1($files[$index]);
                if ((!($bufferedImageArray[$index]).defined)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unable to read file: ') ~ JR.str($files[$index].getPath_0()))));
                }
            }
            }
            $!jf_imageProcessorInput = JR.c('org::allbinary::media::image::ImageProcessorInput').new.jinit_ImageProcessorInput_2($files, $bufferedImageArray);
            $!jf_fileJDialog.setVisible_1(False);
            if ((($jsf_ImageToolJFrame__imageProcessorInputCompositeInterface).defined)) {
                $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface.setImageProcessorInput_1($!jf_imageProcessorInput);
            }
            CATCH { default {
                my $jcaughtN80343 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80343, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80343;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'onFiles', $e);
                } else {
                    JR.throw($jcaughtN80343);
                }
            } }
        }
    }
    method fileJMenuActionPerformed_1($evt is copy) {
    }
    method analyzeJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'analyzeJMenuItemActionPerformed');
            $!jf_analysisActionJDialog.setVisible_1(True);
            CATCH { default {
                my $jcaughtN81141 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81141, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81141;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'analyzeJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN81141);
                }
            } }
        }
    }
    method generateRotationSpriteJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed');
            my $spriteImageJPanel = JR.c('org::allbinary::image::gui::RotationSpriteImageJPanel').new.jinit_RotationSpriteImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($spriteImageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $spriteImageJPanel;
            CATCH { default {
                my $jcaughtN81377 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81377, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81377;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'generateRotationSpriteJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN81377);
                }
            } }
        }
    }
    method generateSpriteSplitterMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed');
            my $imageJPanel = JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel').new.jinit_SpriteSplitterImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($imageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $imageJPanel;
            CATCH { default {
                my $jcaughtN81749 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81749, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81749;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'generateRotationMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN81749);
                }
            } }
        }
    }
    method generateRotationMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'generateRotationSpriteJMenuItemActionPerformed');
            my $rotationImageJPanel = JR.c('org::allbinary::image::gui::RotationImageJPanel').new.jinit_RotationImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($rotationImageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $rotationImageJPanel;
            CATCH { default {
                my $jcaughtN82121 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82121, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82121;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'generateRotationMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN82121);
                }
            } }
        }
    }
    method scaleImagesJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'scaleImagesJMenuItemActionPerformed');
            my $resizeImageJPanel = JR.c('org::allbinary::image::gui::ResizeImageJPanel').new.jinit_ResizeImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($resizeImageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $resizeImageJPanel;
            CATCH { default {
                my $jcaughtN82493 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82493, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82493;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN82493);
                }
            } }
        }
    }
    method createIconsJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'createIconsJMenuItemActionPerformed');
            my $createIconImagesJPanel = JR.c('org::allbinary::image::gui::CreateIconImagesJPanel').new.jinit_CreateIconImagesJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($createIconImagesJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $createIconImagesJPanel;
            CATCH { default {
                my $jcaughtN82873 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82873, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82873;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN82873);
                }
            } }
        }
    }
    method canvasImagesJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'canvasImagesJMenuItemActionPerformed');
            my $resizeImageJPanel = JR.c('org::allbinary::image::gui::CanvasImageJPanel').new.jinit_CanvasImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($resizeImageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $resizeImageJPanel;
            CATCH { default {
                my $jcaughtN83253 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83253, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83253;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'scaleImagesJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN83253);
                }
            } }
        }
    }
    method generateMirrorSpriteMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'generateMirrorSpriteJMenuItemActionPerformed');
            my $spriteImageJPanel = JR.c('org::allbinary::image::gui::MirrorSpriteImageJPanel').new.jinit_MirrorSpriteImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($spriteImageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $spriteImageJPanel;
            CATCH { default {
                my $jcaughtN83633 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83633, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83633;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'generateMirrorSpriteJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN83633);
                }
            } }
        }
    }
    method mirrorJMenuItemActionPerformed_1($evt is copy) {
        {
            $!jf_logUtil.putF_3('Starting', self, 'generateMirrorJMenuItemActionPerformed');
            my $mirrorImageJPanel = JR.c('org::allbinary::image::gui::MirrorImageJPanel').new.jinit_MirrorImageJPanel_1($!jf_imageProcessorInput);
            $!jf_jPanel1.removeAll_0();
            $!jf_jPanel1.add_1($mirrorImageJPanel);
            $!jf_jPanel1.updateUI_0();
            $jsf_ImageToolJFrame__imageProcessorInputCompositeInterface = $mirrorImageJPanel;
            CATCH { default {
                my $jcaughtN83987 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83987, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83987;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'generateMirrorJMenuItemActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN83987);
                }
            } }
        }
    }
    method getColorRangeInterface_0() {
        my $colorRangeInterface = JR.c('org::allbinary::media::image::analysis::ColorRange').new.jinit_ColorRange_0();
        $colorRangeInterface.setMinRed_1(self.getMinRedJTextField_0().getText_0().intValue_0());
        $colorRangeInterface.setMaxRed_1(self.getMaxRedJTextField_0().getText_0().intValue_0());
        $colorRangeInterface.setMinGreen_1(self.getMinGreenJTextField_0().getText_0().intValue_0());
        $colorRangeInterface.setMaxGreen_1(self.getMaxGreenJTextField_0().getText_0().intValue_0());
        $colorRangeInterface.setMinBlue_1(self.getMinBlueJTextField_0().getText_0().intValue_0());
        $colorRangeInterface.setMaxBlue_1(self.getMaxBlueJTextField_0().getText_0().intValue_0());
        return $colorRangeInterface;
    }
    method getMaxBlueJTextField_0() {
        return $!jf_maxBlueJTextField;
    }
    method setMaxBlueJTextField_1($maxBlueJTextField is copy) {
        $!jf_maxBlueJTextField = $!jf_maxBlueJTextField;
    }
    method getMaxGreenJTextField_0() {
        return $!jf_maxGreenJTextField;
    }
    method setMaxGreenJTextField_1($maxGreenJTextField is copy) {
        $!jf_maxGreenJTextField = $!jf_maxGreenJTextField;
    }
    method getMaxRedJTextField_0() {
        return $!jf_maxRedJTextField;
    }
    method setMaxRedJTextField_1($maxRedJTextField is copy) {
        $!jf_maxRedJTextField = $!jf_maxRedJTextField;
    }
    method getMinBlueJTextField_0() {
        return $!jf_minBlueJTextField;
    }
    method setMinBlueJTextField_1($minBlueJTextField is copy) {
        $!jf_minBlueJTextField = $!jf_minBlueJTextField;
    }
    method getMinGreenJTextField_0() {
        return $!jf_minGreenJTextField;
    }
    method setMinGreenJTextField_1($minGreenJTextField is copy) {
        $!jf_minGreenJTextField = $!jf_minGreenJTextField;
    }
    method getMinRedJTextField_0() {
        return $!jf_minRedJTextField;
    }
    method setMinRedJTextField_1($minRedJTextField is copy) {
        $!jf_minRedJTextField = $!jf_minRedJTextField;
    }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.fileJMenuActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.openImageJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.processingJMenuActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.analyzeJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.generateMirrorSpriteMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.generateRotationSpriteJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.generateSpriteSplitterMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.generateRotationMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.createStripImageJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.mirrorJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.scaleImagesJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.canvasImagesJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.createIconsJMenuItemActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 is java::lang::Object does java::util::Comparator {

    submethod TWEAK() { $jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 or org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1.jclinit; }

    method jclinit() {
        return if $jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1;
        $jci_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 = True;
    }

    method initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1() {
        self;
    }
        method jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0() {
            self.jinit_Object_0();
            self.initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1();
            self;
        }
        method compare_2($file1 is copy, $file2 is copy) {
            my $fileNameIndexValue1 = self.extractIndexNumberIfAnyFromFileName_1($file1.getName_0());
            my $fileNameIndexValue2 = self.extractIndexNumberIfAnyFromFileName_1($file2.getName_0());
            return JR.i32($fileNameIndexValue1 - $fileNameIndexValue2);
        }
        method extractIndexNumberIfAnyFromFileName_1($name is copy) {
            my $i = 0;
            {
                my $start = JR.i32($name.lastIndexOf_1(95) + 1);
                my $end = $name.lastIndexOf_1(46);
                my $number = $name.substring_2($start, $end);
                $i = JR.c('java::lang::Integer').parseInt_1($number);
                CATCH { default {
                    my $jcaughtN89257 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN89257, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN89257;
                $i = 0;
                    } else {
                        JR.throw($jcaughtN89257);
                    }
                } }
            }
            return $i;
        }
}


JR.register('org::allbinary::image::gui::ImageToolJFrame', org::allbinary::image::gui::ImageToolJFrame);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14);
JR.register('org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1', org::allbinary::image::gui::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1);

