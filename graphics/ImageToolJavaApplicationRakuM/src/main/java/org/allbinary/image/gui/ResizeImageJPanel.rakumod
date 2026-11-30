# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::media::image::ImageProcessorInputCompositeInterface;
need java::lang::Thread;
need java::lang::Thread;
need java::lang::Thread;
need java::lang::Thread;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_ResizeImageJPanel;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3;
my $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4;

class org::allbinary::image::gui::ResizeImageJPanel is javax::swing::JPanel does org::allbinary::media::image::ImageProcessorInputCompositeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageProcessorInput is rw = Any;
    has $.jf_aboveJButton is rw = Any;
    has $.jf_adjustFor16AboveJButton is rw = Any;
    has $.jf_adjustFor16BelowJButton is rw = Any;
    has $.jf_floatPercentJTextField is rw = Any;
    has $.jf_jComboBox1 is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLabel3 is rw = Any;
    has $.jf_jTextField1 is rw = Any;
    has $.jf_jTextField2 is rw = Any;
    has $.jf_updateJButton is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel or org::allbinary::image::gui::ResizeImageJPanel.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel;
        $jci_ResizeImageJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ResizeImageJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ResizeImageJPanel_1($imageProcessorInput is copy) {
        self.jinit_JPanel_0();
        self.initFields_ResizeImageJPanel();
        self.initComponents_0();
        $!jf_imageProcessorInput = $imageProcessorInput;
        my $numberStringArray = JR.newArray(101, Any);
        $numberStringArray[0] = JR.c('java::lang::Integer').toString_1(JR.i32(-1));
        {
            my $index = 1;
            loop (; ($index < 100); JR.inc('INT', $index, 1)) {
            $numberStringArray[$index] = JR.c('java::lang::Integer').toString_1($index);
        }
        }
        $!jf_jComboBox1.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1($numberStringArray));
        my $araster = $!jf_imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0();
        if ((!($araster).defined)) {
            JR.c('java::lang::System').jsget_out.println_1('there is no Alpha channel!!!!!!!!!');
        } else {
            JR.c('java::lang::System').jsget_out.println_1('Alpha channel found !');
        }
        self;
    }
    method process_0() {
        JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1(self).start_0();
    }
    method update_0() {
        JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1(self).start_0();
    }
    method updateFor16Above_0() {
        JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1(self).start_0();
    }
    method updateFor16Below_0() {
        JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1(self).start_0();
    }
    method getImageProcessorInput_0() {
        return $!jf_imageProcessorInput;
    }
    method setImageProcessorInput_1($imageProcessorInput is copy) {
        $!jf_imageProcessorInput = $imageProcessorInput;
    }
    method initComponents_0() {
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jComboBox1 = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_aboveJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jTextField1 = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel3 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jTextField2 = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_updateJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_floatPercentJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_adjustFor16AboveJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_adjustFor16BelowJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1.setText_1('Percent:');
        $!jf_jComboBox1.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1(['Item 1', 'Item 2', 'Item 3', 'Item 4',]));
        $!jf_aboveJButton.setText_1('Process');
        $!jf_aboveJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1(self));
        $!jf_jLabel2.setText_1('Width:');
        $!jf_jLabel3.setText_1('Height:');
        $!jf_updateJButton.setText_1('Update');
        $!jf_updateJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1(self));
        $!jf_floatPercentJTextField.setText_1('-1.000000');
        $!jf_floatPercentJTextField.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(120, 22));
        $!jf_adjustFor16AboveJButton.setText_1('Adjust for 16 Above');
        $!jf_adjustFor16AboveJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1(self));
        $!jf_adjustFor16BelowJButton.setText_1('Adjust for 16 Below');
        $!jf_adjustFor16BelowJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4').new.jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1(self));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_jLabel1).addComponent_1($!jf_jLabel2).addComponent_1($!jf_jLabel3)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, False).addComponent_4($!jf_jComboBox1, 0, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_jTextField1).addComponent_1($!jf_jTextField2)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_UNRELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_floatPercentJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_adjustFor16AboveJButton).addComponent_1($!jf_adjustFor16BelowJButton)).addContainerGap_2(JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE)).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_updateJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_aboveJButton).addGap_3(0, 250, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_4($!jf_jComboBox1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_floatPercentJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_4($!jf_jTextField1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel2).addComponent_1($!jf_adjustFor16AboveJButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel3).addComponent_4($!jf_jTextField2, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_adjustFor16BelowJButton)).addGap_3(18, 18, 18).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_aboveJButton).addComponent_1($!jf_updateJButton)).addContainerGap_2(175, JR.c('java::lang::Short').jsget_MAX_VALUE)));
    }
    method aboveJButtonActionPerformed_1($evt is copy) {
        self.process_0();
    }
    method updateJButtonActionPerformed_1($evt is copy) {
        self.update_0();
    }
    method adjustFor16AboveJButtonActionPerformed_1($evt is copy) {
        self.updateFor16Above_0();
    }
    method adjustFor16BelowJButtonActionPerformed_1($evt is copy) {
        self.updateFor16Below_0();
    }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
                my $percent = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_jComboBox1.getSelectedItem_0());
                my $percentAsFloat = JR.c('java::lang::Float').parseFloat_1($!jf_jouter.jf_floatPercentJTextField.getText_0());
                my $imageProcessorInput = $!jf_jouter.getImageProcessorInput_0();
                my $files = $imageProcessorInput.getFiles_0();
                my $generatedBufferedImageArray = Any;
                if (($percentAsFloat.intValue_0() != JR.i32(-1))) {
                    $generatedBufferedImageArray = $imageUtil.createBufferedImage2_3($imageProcessorInput.getBufferedImageArray_0(), $percentAsFloat, True);
                } elsif (($percent.intValue_0() != JR.i32(-1))) {
                    $generatedBufferedImageArray = $imageUtil.createBufferedImageForResize_3($imageProcessorInput.getBufferedImageArray_0(), $percent, True);
                } else {
                    my $width = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_jTextField1.getText_0());
                    my $height = JR.c('java::lang::Integer').valueOf_1($!jf_jouter.jf_jTextField2.getText_0());
                    $generatedBufferedImageArray = $imageUtil.createBufferedImage3_4($imageProcessorInput.getBufferedImageArray_0(), $width, $height, True);
                }
                my $araster = $generatedBufferedImageArray[0].getAlphaRaster_0();
                if ((!($araster).defined)) {
                    JR.c('java::lang::System').jsget_out.println_1('No Alpha Channel In Result');
                } else {
                    JR.c('java::lang::System').jsget_out.println_1('Found Alpha Channel In Result');
                }
                my $imagePersistanceUtil = JR.c('org::allbinary::media::image::ImagePersistanceUtil').getInstance_0();
                {
                    my $index = 0;
                    loop (; ($index < $generatedBufferedImageArray.elems); JR.inc('INT', $index, 1)) {
                    $imagePersistanceUtil.saveWithBatik_2(JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFile_1($files[$index]), $generatedBufferedImageArray[$index]);
                }
                }
                $!jf_jouter.getParent_0().repaint_0();
                CATCH { default {
                    my $jcaughtN76919 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN76919, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN76919;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN76919);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $imageProcessorInput = $!jf_jouter.getImageProcessorInput_0();
                my $size = $imageProcessorInput.getBufferedImageArray_0().elems;
                my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
                my $bufferedImage = Any;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    $bufferedImage = $bufferedImageArray[0];
                    $!jf_jouter.jf_jTextField1.setText_1(JR.c('java::lang::Integer').toString_1($bufferedImage.getWidth_0()));
                    $!jf_jouter.jf_jTextField2.setText_1(JR.c('java::lang::Integer').toString_1($bufferedImage.getHeight_0()));
                }
                }
                $!jf_jouter.getParent_0().repaint_0();
                CATCH { default {
                    my $jcaughtN78445 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN78445, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN78445;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN78445);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $imageProcessorInput = $!jf_jouter.getImageProcessorInput_0();
                my $size = $imageProcessorInput.getBufferedImageArray_0().elems;
                my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
                my $bufferedImage = Any;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    $bufferedImage = $bufferedImageArray[0];
                    $!jf_jouter.jf_jTextField1.setText_1(JR.c('java::lang::Integer').toString_1(JR.i32(JR.idiv($bufferedImage.getWidth_0(), 16) * 16)));
                    $!jf_jouter.jf_jTextField2.setText_1(JR.c('java::lang::Integer').toString_1(JR.i32(JR.idiv($bufferedImage.getHeight_0(), 16) * 16)));
                }
                }
                $!jf_jouter.getParent_0().repaint_0();
                CATCH { default {
                    my $jcaughtN79201 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN79201, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN79201;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN79201);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $imageProcessorInput = $!jf_jouter.getImageProcessorInput_0();
                my $size = $imageProcessorInput.getBufferedImageArray_0().elems;
                my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
                my $bufferedImage = Any;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    $bufferedImage = $bufferedImageArray[0];
                    $!jf_jouter.jf_jTextField1.setText_1(JR.c('java::lang::Integer').toString_1(JR.i32((JR.i32((JR.idiv($bufferedImage.getWidth_0(), 16)) + 1)) * 16)));
                    $!jf_jouter.jf_jTextField2.setText_1(JR.c('java::lang::Integer').toString_1(JR.i32((JR.i32((JR.idiv($bufferedImage.getHeight_0(), 16)) + 1)) * 16)));
                }
                }
                $!jf_jouter.getParent_0().repaint_0();
                CATCH { default {
                    my $jcaughtN79993 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN79993, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN79993;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN79993);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 = True;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.aboveJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 = True;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.updateJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 = True;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.adjustFor16AboveJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 or org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4;
        $jci_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 = True;
    }

    method initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.adjustFor16BelowJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::image::gui::ResizeImageJPanel', org::allbinary::image::gui::ResizeImageJPanel);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_process_1);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_update_1);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3);
JR.register('org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4', org::allbinary::image::gui::ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4);

