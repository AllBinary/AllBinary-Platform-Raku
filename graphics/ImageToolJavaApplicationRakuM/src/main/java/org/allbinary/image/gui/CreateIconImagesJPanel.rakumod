# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::media::image::ImageProcessorInputCompositeInterface;
need java::lang::Thread;
need java::awt::event::ActionListener;
my $jci_CreateIconImagesJPanel;
my $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1;
my $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1;

class org::allbinary::image::gui::CreateIconImagesJPanel is javax::swing::JPanel does org::allbinary::media::image::ImageProcessorInputCompositeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageProcessorInput is rw = Any;
    has $.jf_aboveJButton is rw = Any;

    submethod TWEAK() { $jci_CreateIconImagesJPanel or org::allbinary::image::gui::CreateIconImagesJPanel.jclinit; }

    method jclinit() {
        return if $jci_CreateIconImagesJPanel;
        $jci_CreateIconImagesJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_CreateIconImagesJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CreateIconImagesJPanel_1($imageProcessorInput is copy) {
        self.jinit_JPanel_0();
        self.initFields_CreateIconImagesJPanel();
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
        my $araster = $!jf_imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0();
        if ((!($araster).defined)) {
            JR.c('java::lang::System').jsget_out.println_1('there is no Alpha channel!!!!!!!!!');
        } else {
            JR.c('java::lang::System').jsget_out.println_1('Alpha channel found !');
        }
        self;
    }
    method process_0() {
        JR.c('org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1').new.jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1(self).start_0();
    }
    method getImageProcessorInput_0() {
        return $!jf_imageProcessorInput;
    }
    method setImageProcessorInput_1($imageProcessorInput is copy) {
        $!jf_imageProcessorInput = $imageProcessorInput;
    }
    method initComponents_0() {
        $!jf_aboveJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_aboveJButton.setText_1('Process');
        $!jf_aboveJButton.addActionListener_1(JR.c('org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1').new.jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1(self));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_aboveJButton).addGap_3(0, 335, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_aboveJButton).addContainerGap_2(286, JR.c('java::lang::Short').jsget_MAX_VALUE)));
    }
    method aboveJButtonActionPerformed_1($evt is copy) {
        self.process_0();
    }
}

class org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 is java::lang::Thread {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 or org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1.jclinit; }

    method jclinit() {
        return if $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1;
        $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 = True;
        java::lang::Thread.jclinit;
    }

    method initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1() {
        self;
    }
        method jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1($jouter is copy) {
            self.jinit_Thread_0();
            self.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
                my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                my $imageProcessorInput = $!jf_jouter.getImageProcessorInput_0();
                my $files = $imageProcessorInput.getFiles_0();
                my $iconWidthList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                my $iconHeightList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                $iconWidthList.add_1(864);
                $iconHeightList.add_1(864);
                my $ANDROID = 'android-icon-';
                my $IOS = 'ios-icon-';
                my $size = $iconWidthList.size_0();
                my $width = 0;
                my $height = 0;
                {
                    my $index2 = 0;
                    loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
                    $width = ($iconWidthList.get_1($index2)).intValue_0();
                    $height = ($iconHeightList.get_1($index2)).intValue_0();
                    my $generatedBufferedImageArray = $imageUtil.createBufferedImage3_4($imageProcessorInput.getBufferedImageArray_0(), $width, $height, True);
                    my $imagePersistanceUtil = JR.c('org::allbinary::media::image::ImagePersistanceUtil').getInstance_0();
                    {
                        my $index = 0;
                        loop (; ($index < $generatedBufferedImageArray.elems); JR.inc('INT', $index, 1)) {
                        my $filePath = $files[$index].getAbsolutePath_0();
                        my $endIndex = $filePath.lastIndexOf_1(92);
                        my $path = $filePath.substring_2(0, JR.i32($endIndex + 1));
                        $stringMaker.delete_2(0, $stringMaker.length_0());
                        $stringMaker.append_1($path).append_1($ANDROID).appendint_1($width).append_1(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf__PNG);
                        my $newFilePath = $stringMaker.toString_0();
                        $imagePersistanceUtil.saveWithBatik_2(JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($newFilePath), $generatedBufferedImageArray[$index]);
                        $stringMaker.delete_2(0, $stringMaker.length_0());
                        $stringMaker.append_1($path).append_1($IOS).appendint_1($width).append_1(JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf__PNG);
                        $newFilePath = $stringMaker.toString_0();
                        $imagePersistanceUtil.saveWithBatik_2(JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($newFilePath), $generatedBufferedImageArray[$index]);
                    }
                    }
                }
                }
                $!jf_jouter.getParent_0().repaint_0();
                CATCH { default {
                    my $jcaughtN74279 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN74279, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN74279;
                $logUtil.put_4($!jf_jouter.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN74279);
                    }
                } }
            }
        }
}

class org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 or org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1;
        $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 = True;
    }

    method initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.aboveJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::image::gui::CreateIconImagesJPanel', org::allbinary::image::gui::CreateIconImagesJPanel);
JR.register('org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1', org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1);
JR.register('org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1', org::allbinary::image::gui::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1);

