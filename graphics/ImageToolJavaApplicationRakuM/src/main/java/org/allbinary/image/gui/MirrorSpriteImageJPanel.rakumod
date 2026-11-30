# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::media::image::ImageProcessorInputCompositeInterface;
need java::lang::Thread;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_MirrorSpriteImageJPanel;
my $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1;
my $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1;
my $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2;
my $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3;

class org::allbinary::image::gui::MirrorSpriteImageJPanel is javax::swing::JPanel does org::allbinary::media::image::ImageProcessorInputCompositeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageStrings is rw = Any;
    has $.jf_imageProcessorInput is rw = Any;
    has $.jf_result is rw = Any;
    has $.jf_generateJButton is rw = Any;
    has $.jf_horizontalJCheckBox is rw = Any;
    has $.jf_imageHeightIsFrameSizeJCheckBox is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLayeredPane1 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_jPanel2 is rw = Any;
    has $.jf_jPanel3 is rw = Any;
    has $.jf_verticleJCheckBox is rw = Any;
    has $.jf_writeOverOriginalJCheckBox is rw = Any;

    submethod TWEAK() { $jci_MirrorSpriteImageJPanel or org::allbinary::image::gui::MirrorSpriteImageJPanel.jclinit; }

    method jclinit() {
        return if $jci_MirrorSpriteImageJPanel;
        $jci_MirrorSpriteImageJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_MirrorSpriteImageJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageStrings = JR.c('org::allbinary::media::image::ImageStrings').getInstance_0();
        self;
    }
    method jinit_MirrorSpriteImageJPanel_1($imageProcessorInput is copy) {
        self.jinit_JPanel_0();
        self.initFields_MirrorSpriteImageJPanel();
        $!jf_logUtil.putF_3('Starting', self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_imageProcessorInput = $imageProcessorInput;
        self;
    }
    method process_0() {
        JR.c('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1').new.jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1_1(self).start_0();
    }
    method initComponents_0() {
        $!jf_jLayeredPane1 = JR.c('javax::swing::JLayeredPane').new.jinit_JLayeredPane_0();
        $!jf_jPanel1 = JR.c('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1').new.jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1_1(self);
        $!jf_jPanel2 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_imageHeightIsFrameSizeJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_horizontalJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_verticleJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_writeOverOriginalJCheckBox = JR.c('javax::swing::JCheckBox').new.jinit_JCheckBox_0();
        $!jf_generateJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jPanel3 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        my $jPanel1Layout = JR.c('org::allbinary::image::gui::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel1);
        $!jf_jPanel1.setLayout_1($jPanel1Layout);
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_3(0, 507, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_3(0, 230, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $!jf_imageHeightIsFrameSizeJCheckBox.setSelected_1(True);
        $!jf_imageHeightIsFrameSizeJCheckBox.setText_1('Image Height Is Frame Size');
        $!jf_imageHeightIsFrameSizeJCheckBox.setEnabled_1(False);
        $!jf_imageHeightIsFrameSizeJCheckBox.addActionListener_1(JR.c('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2').new.jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2_1(self));
        $!jf_horizontalJCheckBox.setSelected_1(True);
        $!jf_horizontalJCheckBox.setText_1('Horizontal');
        $!jf_horizontalJCheckBox.setEnabled_1(False);
        $!jf_verticleJCheckBox.setText_1('Verticle');
        $!jf_verticleJCheckBox.setEnabled_1(False);
        $!jf_writeOverOriginalJCheckBox.setText_1('Write Over Original');
        $!jf_generateJButton.setText_1('Generate');
        $!jf_generateJButton.addActionListener_1(JR.c('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3').new.jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3_1(self));
        my $jPanel2Layout = JR.c('org::allbinary::image::gui::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel2);
        $!jf_jPanel2.setLayout_1($jPanel2Layout);
        $jPanel2Layout.setHorizontalGroup_1($jPanel2Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($jPanel2Layout.createSequentialGroup_0().addContainerGap_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).add_1($!jf_verticleJCheckBox).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_UNRELATED).add_1($!jf_horizontalJCheckBox).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($!jf_imageHeightIsFrameSizeJCheckBox).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($!jf_writeOverOriginalJCheckBox).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_1($!jf_generateJButton)));
        $jPanel2Layout.setVerticalGroup_1($jPanel2Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($jPanel2Layout.createSequentialGroup_0().add_1($jPanel2Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_BASELINE).add_4($!jf_imageHeightIsFrameSizeJCheckBox, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).add_1($!jf_horizontalJCheckBox).add_1($!jf_verticleJCheckBox).add_1($!jf_writeOverOriginalJCheckBox).add_4($!jf_generateJButton, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, 25, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE)).addContainerGap_0()));
        $!jf_jLabel2.setText_1('Results:');
        my $jPanel3Layout = JR.c('org::allbinary::image::gui::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel3);
        $!jf_jPanel3.setLayout_1($jPanel3Layout);
        $jPanel3Layout.setHorizontalGroup_1($jPanel3Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($jPanel3Layout.createSequentialGroup_0().add_1($!jf_jLabel2).addContainerGap_2(448, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $jPanel3Layout.setVerticalGroup_1($jPanel3Layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($!jf_jLabel2));
        my $layout = JR.c('org::allbinary::image::gui::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_TRAILING, $layout.createSequentialGroup_0().addContainerGap_0().add_4($!jf_jPanel3, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addContainerGap_0()).add_4($!jf_jPanel1, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).add_1($layout.createSequentialGroup_0().add_4($!jf_jPanel2, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).addContainerGap_2(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_LEADING).add_1($layout.createSequentialGroup_0().add_4($!jf_jPanel2, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, 25, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_4($!jf_jPanel3, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_PREFERRED_SIZE).addPreferredGap_1(JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_LayoutStyle.jf_RELATED).add_4($!jf_jPanel1, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('org::allbinary::image::gui::org').jsget_jdesktop.jf_layout.jf_GroupLayout.jf_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)));
    }
    method generateJButtonActionPerformed_1($evt is copy) {
        self.process_0();
    }
    method imageHeightIsFrameSizeJCheckBoxActionPerformed_1($evt is copy) {
    }
    method getImageProcessorInput_0() {
        return $!jf_imageProcessorInput;
    }
    method setImageProcessorInput_1($imageProcessorInput is copy) {
        $!jf_imageProcessorInput = $imageProcessorInput;
    }
}

class org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 or org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1.jclinit; }

    method jclinit() {
        return if $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1;
        $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1() {
        self;
    }
        method jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $generatedBufferedImageArray = Any;
                my $imageProcessorInput = $!jf_jouter.getImageProcessorInput_0();
                my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
                {
                    my $index = 0;
                    loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
                    $generatedBufferedImageArray = JR.c('org::allbinary::media::image::MirrorImageUtil').getInstance_0().getImages_3($bufferedImageArray[$index], $!jf_jouter.jf_verticleJCheckBox.isSelected_0(), $!jf_jouter.jf_horizontalJCheckBox.isSelected_0());
                    $!jf_jouter.jf_result = JR.c('org::allbinary::media::image::BufferedImageUtil2').getInstance_0().createSpriteImage_1($generatedBufferedImageArray);
                    $!jf_jouter.getParent_0().repaint_0();
                    my $file = $imageProcessorInput.getFiles_0()[$index];
                    if ((!$!jf_jouter.jf_writeOverOriginalJCheckBox.isSelected_0())) {
                        my $filePath = $file.getAbsolutePath_0();
                        my $extensionIndex = $filePath.indexOf_1($!jf_jouter.jf_imageStrings.jf_PNG_EXTENSION);
                        $filePath = (JR.s((JR.s($filePath.substring_2(0, $extensionIndex)) ~ JR.s('_mirror'))) ~ JR.s($!jf_jouter.jf_imageStrings.jf_PNG_EXTENSION));
                        $logUtil.putF_3((JR.s('Renamed File: ') ~ JR.s($filePath)), self, $!jf_jouter.jf_commonStrings.jf_RUN);
                        $file = JR.c('java::io::File').new.jinit_File_1($filePath);
                    }
                    my $isWritten = JR.c('javax::imageio::ImageIO').write_3($!jf_jouter.jf_result, $!jf_jouter.jf_imageStrings.jf_PNG, $file);
                    $logUtil.putF_3((JR.s((JR.s((JR.s('File: ') ~ JR.str($file))) ~ JR.s(' Wrote: '))) ~ JR.str($isWritten)), self, $!jf_jouter.jf_commonStrings.jf_RUN);
                }
                }
                CATCH { default {
                    my $jcaughtN76058 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN76058, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN76058;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN76058);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 is javax::swing::JPanel {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 or org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1;
        $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_JPanel_0();
            self.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method paint_1($graphics is copy) {
            if ((($!jf_jouter.jf_result).defined)) {
                $graphics.drawImage_6($!jf_jouter.jf_result, 0, 0, $!jf_jouter.jf_result.getWidth_1(Any), $!jf_jouter.jf_result.getHeight_1(Any), Any);
            }
        }
}

class org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 or org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2;
        $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 = True;
    }

    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.imageHeightIsFrameSizeJCheckBoxActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 or org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3;
        $jci_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 = True;
    }

    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.generateJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::image::gui::MirrorSpriteImageJPanel', org::allbinary::image::gui::MirrorSpriteImageJPanel);
JR.register('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1', org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1);
JR.register('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1', org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1);
JR.register('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2', org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2);
JR.register('org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3', org::allbinary::image::gui::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3);

