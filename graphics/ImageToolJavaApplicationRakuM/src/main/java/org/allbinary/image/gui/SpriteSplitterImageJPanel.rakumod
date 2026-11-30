# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::media::image::ImageProcessedVisitor;
need java::lang::Thread;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_SpriteSplitterImageJPanel;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7;
my $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8;

class org::allbinary::image::gui::SpriteSplitterImageJPanel is javax::swing::JPanel does org::allbinary::media::image::ImageProcessedVisitor {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_imageStrings is rw = Any;
    has $.jf_imageProcessorInput is rw = Any;
    has $.jf_result is rw = Any;
    has $.jf_generateJButton is rw = Any;
    has $.jf_heightReductionTextField is rw = Any;
    has $.jf_increaseHeightTextField is rw = Any;
    has $.jf_increaseWidthTextField is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLabel3 is rw = Any;
    has $.jf_jLabel4 is rw = Any;
    has $.jf_jLabel5 is rw = Any;
    has $.jf_jLabel6 is rw = Any;
    has $.jf_jLabel7 is rw = Any;
    has $.jf_jLabel8 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_jPanel2 is rw = Any;
    has $.jf_spriteTypeJComboBox is rw = Any;
    has $.jf_totalAnimationsJComboBox is rw = Any;
    has $.jf_totalFramesJComboBox is rw = Any;
    has $.jf_widthReductionTextField is rw = Any;
    has $.jf_writeOverOriginalJCheckBox is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel or org::allbinary::image::gui::SpriteSplitterImageJPanel.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel;
        $jci_SpriteSplitterImageJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_SpriteSplitterImageJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_imageStrings = JR.c('org::allbinary::media::image::ImageStrings').getInstance_0();
        self;
    }
    method jinit_SpriteSplitterImageJPanel_1($imageProcessorInput is copy) {
        self.jinit_JPanel_0();
        self.initFields_SpriteSplitterImageJPanel();
        self.initComponents_0();
        $!jf_imageProcessorInput = $imageProcessorInput;
        self;
    }
    method process_0() {
        JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1(self).start_0();
    }
    method initComponents_0() {
        $!jf_writeOverOriginalJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_widthReductionTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel5 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jPanel1 = JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1(self);
        $!jf_jLabel4 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel6 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_heightReductionTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_generateJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jPanel2 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_totalFramesJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        my $size = 70;
        my $animationStringArray2 = JR.newArray(JR.i32($size - 1), Any);
        {
            my $index = 1;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $animationStringArray2[JR.i32($index - 1)] = JR.c('java::lang::Integer').toString_1($index);
        }
        }
        $!jf_totalFramesJComboBox.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1($animationStringArray2));
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_totalAnimationsJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        my $animationStringArray = JR.newArray(JR.i32($size - 1), Any);
        {
            my $index = 1;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $animationStringArray[JR.i32($index - 1)] = JR.c('java::lang::Integer').toString_1($index);
        }
        }
        $!jf_totalAnimationsJComboBox.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1($animationStringArray));
        $!jf_jLabel3 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_spriteTypeJComboBox = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_spriteTypeJComboBox.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1([JR.c('org::allbinary::media::image::SpriteSplitterUtil').getInstance_0().jf_DIRECTIONAL_ANIMATIONS, JR.c('org::allbinary::media::image::SpriteSplitterUtil').getInstance_0().jf_HORIZONTAL_ANIMATIONS, JR.c('org::allbinary::media::image::SpriteSplitterUtil').getInstance_0().jf_HORIZONTAL_SPRITE,]));
        $!jf_jLabel7 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_increaseWidthTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel8 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_increaseHeightTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_writeOverOriginalJCheckBox.setText_1('Write Over Original');
        $!jf_writeOverOriginalJCheckBox.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1(self));
        $!jf_widthReductionTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_widthReductionTextField.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1(self));
        $!jf_jLabel5.setText_1('Less Width:');
        $!jf_jLabel4.setText_1('Results:');
        my $jPanel1Layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel1);
        $!jf_jPanel1.setLayout_1($jPanel1Layout);
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_1($!jf_jLabel4).addGap_3(0, 0, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_1($!jf_jLabel4).addGap_3(0, 184, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $!jf_jLabel6.setText_1('Less Height:');
        $!jf_heightReductionTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_generateJButton.setText_1('Generate');
        $!jf_generateJButton.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1(self));
        $!jf_jLabel1.setText_1('Row Total:');
        $!jf_totalFramesJComboBox.setSelectedIndex_1(1);
        $!jf_totalFramesJComboBox.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1(self));
        $!jf_jLabel2.setText_1('Column Total :');
        $!jf_totalAnimationsJComboBox.setSelectedIndex_1(3);
        $!jf_totalAnimationsJComboBox.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1(self));
        $!jf_jLabel3.setText_1('Type:');
        $!jf_spriteTypeJComboBox.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1(self));
        my $jPanel2Layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel2);
        $!jf_jPanel2.setLayout_1($jPanel2Layout);
        $jPanel2Layout.setHorizontalGroup_1($jPanel2Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_jLabel1).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_totalFramesJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 48, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel2).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_totalAnimationsJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 39, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel3).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_spriteTypeJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 172, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $jPanel2Layout.setVerticalGroup_1($jPanel2Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel2Layout.createSequentialGroup_0().addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_1($jPanel2Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_4($!jf_totalFramesJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel2).addComponent_4($!jf_totalAnimationsJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel3).addComponent_4($!jf_spriteTypeJComboBox, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))));
        $!jf_jLabel7.setText_1('More Width:');
        $!jf_increaseWidthTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_increaseWidthTextField.addActionListener_1(JR.c('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8').new.jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1(self));
        $!jf_jLabel8.setText_1('More Height:');
        $!jf_increaseHeightTextField.setText_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($!jf_jPanel2, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 415, JR.c('java::lang::Short').jsget_MAX_VALUE).addGap_3(78, 78, 78)).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_writeOverOriginalJCheckBox).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_generateJButton)).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel5).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_widthReductionTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 41, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel6).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_heightReductionTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 46, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel7).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_increaseWidthTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 41, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel8).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_increaseHeightTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 46, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))).addGap_3(0, 0, JR.c('java::lang::Short').jsget_MAX_VALUE))).addContainerGap_0()));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($!jf_jPanel2, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel7).addComponent_4($!jf_increaseWidthTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 22, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel8).addComponent_4($!jf_increaseHeightTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel5).addComponent_4($!jf_widthReductionTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 22, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel6).addComponent_4($!jf_heightReductionTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_writeOverOriginalJCheckBox).addComponent_1($!jf_generateJButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
    }
    method writeOverOriginalJCheckBoxActionPerformed_1($evt is copy) {
    }
    method generateJButtonActionPerformed_1($evt is copy) {
        self.process_0();
    }
    method spriteTypeJComboBoxActionPerformed_1($evt is copy) {
        my $spriteSplitterUtil = JR.c('org::allbinary::media::image::SpriteSplitterUtil').getInstance_0();
        $!jf_jLabel1.setText_1($spriteSplitterUtil.jf_ANIMATIONS_LABELS[$!jf_spriteTypeJComboBox.getSelectedIndex_0()]);
        $!jf_jLabel2.setText_1($spriteSplitterUtil.jf_ANIMATIONS_LABELS[JR.i32($!jf_spriteTypeJComboBox.getSelectedIndex_0() + 1)]);
    }
    method totalAnimationsJComboBoxActionPerformed_1($evt is copy) {
    }
    method totalFramesJComboBoxActionPerformed_1($evt is copy) {
    }
    method widthReductionTextFieldActionPerformed_1($evt is copy) {
    }
    method increaseWidthTextFieldActionPerformed_1($evt is copy) {
    }
    method getImageProcessorInput_0() {
        return $!jf_imageProcessorInput;
    }
    method setImageProcessorInput_1($imageProcessorInput is copy) {
        $!jf_imageProcessorInput = $imageProcessorInput;
    }
    method visit_3($generatedBufferedImage is copy, $name is copy, $index is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_VISIT, self, $!jf_commonStrings.jf_VISIT);
        $!jf_result = $generatedBufferedImage;
        self.getParent_0().repaint_0();
        my $file = $!jf_imageProcessorInput.getFiles_0()[$index];
        if ((!$!jf_writeOverOriginalJCheckBox.isSelected_0())) {
            my $filePath = $file.getAbsolutePath_0();
            my $extensionIndex = $filePath.indexOf_1($!jf_imageStrings.jf_PNG_EXTENSION);
            $filePath = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($filePath.substring_2(0, $extensionIndex)).append_1($!jf_commonSeps.jf_UNDERSCORE).append_1($name).append_1($!jf_imageStrings.jf_PNG_EXTENSION).toString_0();
            $file = JR.c('java::io::File').new.jinit_File_1($filePath);
        }
        my $isWritten = JR.c('javax::imageio::ImageIO').write_3(self.jf_result, $!jf_imageStrings.jf_PNG, $file);
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('File: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($file)).append_1(' Wrote: ').appendboolean_1($isWritten).toString_0(), self, $!jf_commonStrings.jf_RUN);
    }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $spriteSplitterUtil = JR.c('org::allbinary::media::image::SpriteSplitterUtil').getInstance_0();
                my $spriteType = $!jf_jouter.jf_spriteTypeJComboBox.getSelectedItem_0();
                my $totalFrames = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_totalFramesJComboBox.getSelectedItem_0());
                my $totalAnimations = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_totalAnimationsJComboBox.getSelectedItem_0());
                my $widthReduction = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_widthReductionTextField.getText_0());
                my $heightReduction = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_heightReductionTextField.getText_0());
                my $increaseWidth = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_increaseWidthTextField.getText_0());
                my $increaseHeight = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_increaseHeightTextField.getText_0());
                $spriteSplitterUtil.process_9($!jf_jouter.getImageProcessorInput_0(), $totalFrames, $totalAnimations, $widthReduction, $heightReduction, $increaseWidth, $increaseHeight, $spriteType, $!jf_jouter);
                CATCH { default {
                    my $jcaughtN79888 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN79888, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN79888;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN79888);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 is javax::swing::JPanel {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_JPanel_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method paint_1($graphics is copy) {
            if ((($!jf_jouter.jf_result).defined)) {
                $graphics.drawImage_6($!jf_jouter.jf_result, 0, 0, $!jf_jouter.jf_result.getWidth_1(Any), $!jf_jouter.jf_result.getHeight_1(Any), Any);
            }
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.writeOverOriginalJCheckBoxActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.widthReductionTextFieldActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.generateJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.totalFramesJComboBoxActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.totalAnimationsJComboBoxActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.spriteTypeJComboBoxActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 or org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8;
        $jci_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 = True;
    }

    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8() {
        self;
    }
        method jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.increaseWidthTextFieldActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel', org::allbinary::image::gui::SpriteSplitterImageJPanel);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7);
JR.register('org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8', org::allbinary::image::gui::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8);

