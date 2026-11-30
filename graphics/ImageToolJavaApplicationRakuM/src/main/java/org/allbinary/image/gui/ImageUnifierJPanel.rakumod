# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need org::allbinary::media::image::ImageProcessorInputCompositeInterface;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::beans::PropertyChangeListener;
need java::awt::event::KeyAdapter;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_ImageUnifierJPanel;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11;
my $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12;

class org::allbinary::image::gui::ImageUnifierJPanel is javax::swing::JPanel does org::allbinary::media::image::ImageProcessorInputCompositeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageStrings is rw = Any;
    has $.jf_imagesRatioUtil is rw = Any;
    has $.jf_imageProcessorInput is rw = Any;
    has $.jf_icon is rw = Any;
    has $.jf_imageUnifierProperties is rw = Any;
    has $.jf_result is rw = Any;
    has $.jf_isImageFillIn is rw = False;
    has $.jf_avgRatioJTextField is rw = Any;
    has $.jf_cellHeightJTextField is rw = Any;
    has $.jf_cellRatioJTextField is rw = Any;
    has $.jf_cellWidthJTextField is rw = Any;
    has $.jf_columnsJTextField is rw = Any;
    has $.jf_downJButton is rw = Any;
    has $.jf_fudgeItJButton is rw = Any;
    has $.jf_imageJList is rw = Any;
    has $.jf_jButton1 is rw = Any;
    has $.jf_jButton2 is rw = Any;
    has $.jf_jButtonOrder is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLabel3 is rw = Any;
    has $.jf_jLabel4 is rw = Any;
    has $.jf_jLabel5 is rw = Any;
    has $.jf_jLabel6 is rw = Any;
    has $.jf_jPanel1 is rw = Any;
    has $.jf_jScrollPane1 is rw = Any;
    has $.jf_jScrollPane2 is rw = Any;
    has $.jf_rowsJTextField is rw = Any;
    has $.jf_upJButton is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel or org::allbinary::image::gui::ImageUnifierJPanel.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel;
        $jci_ImageUnifierJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ImageUnifierJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageStrings = JR.c('org::allbinary::media::image::ImageStrings').getInstance_0();
        $!jf_imagesRatioUtil = JR.c('org::allbinary::media::image::ImagesRatioUtil').getInstance_0();
        $!jf_isImageFillIn = True;
        self;
    }
    method jinit_ImageUnifierJPanel_1($imageProcessorInput is copy) {
        self.jinit_JPanel_0();
        self.initFields_ImageUnifierJPanel();
        self.initComponents_0();
        self.setImageProcessorInput_1($imageProcessorInput);
        self;
    }
    method init_0() {
        {
            my $imageProcessorInput = self.getImageProcessorInput_0();
            my $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0();
            $!jf_icon = JR.newArray($bufferedImageArray.elems, Any);
            my $defaultListModel = JR.c('org::allbinary::image::gui::DefaultListModel').new.jinit_DefaultListModel_0();
            {
                my $index = 0;
                loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
                my $width = $bufferedImageArray[$index].getWidth_0();
                my $height = $bufferedImageArray[$index].getHeight_0();
                my $newWidth = 52;
                my $oldRatio = JR.ddiv($width, $height);
                my $newHeight = JR.d2i((JR.ddiv(JR.d($newWidth), $oldRatio)));
                my $iconBufferedImage = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0().createBufferedImage_4($bufferedImageArray[$index], $newWidth, $newHeight, True);
                $!jf_icon[$index] = JR.c('org::allbinary::image::gui::ImageIconUnique').new.jinit_ImageIconUnique_2($iconBufferedImage, $index);
                $defaultListModel.addElement_1($!jf_icon[$index]);
            }
            }
            $!jf_imageJList.setModel_1($defaultListModel);
            self.updateOnPropertiesChange_0();
            CATCH { default {
                my $jcaughtN76263 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76263, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76263;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN76263);
                }
            } }
        }
    }
    method updateImage_0() {
        {
            my $bufferedImageArray = self.getImageProcessorInput_0().getBufferedImageArray_0();
            my $tempBufferedImageArray = JR.newArray($bufferedImageArray.elems, Any);
            {
                my $index = 0;
                loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
                my $indexedImageIcon = $!jf_imageJList.getModel_0().getElementAt_1($index);
                my $bufferedImage = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0().createBufferedImage_4($bufferedImageArray[$indexedImageIcon.getId_0()], $!jf_imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), $!jf_imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), False);
                $tempBufferedImageArray[$index] = $bufferedImage;
            }
            }
            my $totalImages = JR.arith('MULTIPLY', $!jf_imageUnifierProperties.getRows_0(), $!jf_imageUnifierProperties.getColumns_0());
            my $averageRatio = $!jf_imagesRatioUtil.getAverage_2($tempBufferedImageArray, $totalImages);
            my $averageRatioString = $averageRatio.toString_0();
            if (($averageRatioString.length_0() > 4)) {
                $averageRatioString = $averageRatioString.substring_2(0, 4);
            }
            $!jf_avgRatioJTextField.setText_1($averageRatioString);
            $!jf_fudgeItJButton.setEnabled_1(False);
            if ((!$!jf_imagesRatioUtil.isEqual_2($tempBufferedImageArray, $totalImages))) {
                if ($!jf_isImageFillIn) {
                    $!jf_fudgeItJButton.setEnabled_1(True);
                }
            }
            self.updateImage_1($tempBufferedImageArray);
            CATCH { default {
                my $jcaughtN77211 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77211, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77211;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'updateImage', $e);
                } else {
                    JR.throw($jcaughtN77211);
                }
            } }
        }
    }
    method updateImageWithFudgedImages_0() {
        {
            my $bufferedImageArray = self.getImageProcessorInput_0().getBufferedImageArray_0();
            my $tempBufferedImageArray = JR.newArray($bufferedImageArray.elems, Any);
            {
                my $index = 0;
                loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
                my $indexedImageIcon = $!jf_imageJList.getModel_0().getElementAt_1($index);
                my $bufferedImage = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0().createBufferedImage_4($bufferedImageArray[$indexedImageIcon.getId_0()], $!jf_imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), $!jf_imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), False);
                $tempBufferedImageArray[$index] = $bufferedImage;
            }
            }
            my $totalImages = JR.arith('MULTIPLY', $!jf_imageUnifierProperties.getRows_0(), $!jf_imageUnifierProperties.getColumns_0());
            my $averageRatio = $!jf_imagesRatioUtil.getAverage_2($tempBufferedImageArray, $totalImages);
            my $fudgedBufferedImageArray = $!jf_imagesRatioUtil.fudge_3($tempBufferedImageArray, $totalImages, $averageRatio);
            self.updateImage_1($fudgedBufferedImageArray);
            CATCH { default {
                my $jcaughtN78289 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78289, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78289;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'updateImageWithFudgedImages', $e);
                } else {
                    JR.throw($jcaughtN78289);
                }
            } }
        }
    }
    method updateImage_1($tempBufferedImageArray is copy) {
        $!jf_result = JR.c('org::allbinary::media::image::ImageUnifierUtil').getInstance_0().getImage_2($tempBufferedImageArray, $!jf_imageUnifierProperties);
        my $image = JR.c('org::allbinary::image::gui::ImageIcon').new.jinit_ImageIcon_1($!jf_result);
        my $label = JR.c('javax::swing::JLabel').new.jinit_JLabel_1($image);
        $!jf_jScrollPane2.getViewport_0().add_1($label);
        self.updateUI_0();
    }
    method updateOnPropertiesChange_0() {
        if ((((($!jf_rowsJTextField.getText_0().length_0() > 0) && ($!jf_columnsJTextField.getText_0().length_0() > 0)) && ($!jf_cellWidthJTextField.getText_0().length_0() > 0)) && ($!jf_cellHeightJTextField.getText_0().length_0() > 0))) {
            $!jf_imageUnifierProperties = JR.c('org::allbinary::media::image::ImageUnifierProperties').new.jinit_ImageUnifierProperties_0();
            $!jf_imageUnifierProperties.setRows_1($!jf_rowsJTextField.getText_0());
            $!jf_imageUnifierProperties.setColumns_1($!jf_columnsJTextField.getText_0());
            my $imageUnifierCell = JR.c('org::allbinary::media::image::ImageUnifierCell').new.jinit_ImageUnifierCell_2($!jf_cellWidthJTextField.getText_0(), $!jf_cellHeightJTextField.getText_0());
            $!jf_imageUnifierProperties.setImageUnifierCell_1($imageUnifierCell);
            my $cellRatio = (JR.ddiv(JR.d($imageUnifierCell.getWidth_0()), $imageUnifierCell.getHeight_0()));
            my $cellRatioString = $cellRatio.toString_0();
            if (($cellRatioString.length_0() > 4)) {
                $cellRatioString = $cellRatioString.substring_2(0, 4);
            }
            $!jf_cellRatioJTextField.setText_1($cellRatioString);
            self.updateImage_0();
        }
    }
    method initComponents_0() {
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        $!jf_jScrollPane1 = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_imageJList = JR.c('javax::swing::JList').new.jinit_JList_0();
        $!jf_jScrollPane2 = JR.c('javax::swing::JScrollPane').new.jinit_JScrollPane_0();
        $!jf_jPanel1 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_jButton1 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_upJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_downJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_fudgeItJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_columnsJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_rowsJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel3 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_cellWidthJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel4 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_cellHeightJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel5 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_cellRatioJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel6 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_avgRatioJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jButton2 = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jButtonOrder = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        self.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(500, 375));
        self.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(0, 0));
        $!jf_imageJList.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(50, 0));
        $!jf_jScrollPane1.setViewportView_1($!jf_imageJList);
        $!jf_jButton1.setText_1('Save');
        $!jf_jButton1.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1(self));
        $!jf_upJButton.setText_1('Up');
        $!jf_upJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1(self));
        $!jf_downJButton.setText_1('Down');
        $!jf_downJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1(self));
        $!jf_fudgeItJButton.setText_1('Fudge It!');
        $!jf_fudgeItJButton.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1(self));
        $!jf_jLabel2.setText_1('Columns:');
        $!jf_columnsJTextField.setText_1($commonPhoneStrings.jf_TWO);
        $!jf_columnsJTextField.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1(self));
        $!jf_columnsJTextField.addPropertyChangeListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1(self));
        $!jf_columnsJTextField.addKeyListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1(self));
        $!jf_jLabel1.setText_1('Rows:');
        $!jf_rowsJTextField.setText_1($commonPhoneStrings.jf_TWO);
        $!jf_rowsJTextField.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1(self));
        $!jf_jLabel3.setText_1('Cell Width:');
        $!jf_cellWidthJTextField.setText_1('200');
        $!jf_cellWidthJTextField.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1(self));
        $!jf_jLabel4.setText_1('Cell Height:');
        $!jf_cellHeightJTextField.setText_1('150');
        $!jf_cellHeightJTextField.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1(self));
        $!jf_jLabel5.setText_1('Cell Ratio:');
        $!jf_cellRatioJTextField.setEditable_1(False);
        $!jf_jLabel6.setText_1('Avg Image Ratio:');
        $!jf_avgRatioJTextField.setEditable_1(False);
        $!jf_jButton2.setText_1($!jf_commonStrings.jf_UPDATE);
        $!jf_jButton2.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1(self));
        $!jf_jButtonOrder.setText_1('Order');
        $!jf_jButtonOrder.addActionListener_1(JR.c('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12').new.jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1(self));
        my $jPanel1Layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_jPanel1);
        $!jf_jPanel1.setLayout_1($jPanel1Layout);
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_4($!jf_jButton1, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_4($!jf_upJButton, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 71, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 10, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_downJButton, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 70, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addComponent_5($!jf_fudgeItJButton, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, $jPanel1Layout.createSequentialGroup_0().addComponent_1($!jf_jLabel3).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 99, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, $jPanel1Layout.createSequentialGroup_0().addComponent_1($!jf_jLabel4).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 96, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addComponent_5($!jf_avgRatioJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_jLabel6, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_cellRatioJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_jLabel5, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_cellHeightJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_cellWidthJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_jButton2, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, $jPanel1Layout.createSequentialGroup_0().addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_jLabel2).addComponent_1($!jf_jLabel1)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_rowsJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 103, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_4($!jf_columnsJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 102, JR.c('java::lang::Short').jsget_MAX_VALUE).addGap_3(1, 1, 1)))).addComponent_4($!jf_jButtonOrder, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 151, JR.c('java::lang::Short').jsget_MAX_VALUE)).addContainerGap_0()));
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_jButton1).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_upJButton).addComponent_1($!jf_downJButton)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jButtonOrder).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_fudgeItJButton).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel2).addComponent_4($!jf_columnsJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_4($!jf_rowsJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel3).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_cellWidthJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel4).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_cellHeightJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jButton2).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_jLabel5).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_cellRatioJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addGap_3(7, 7, 7).addComponent_1($!jf_jLabel6).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_avgRatioJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addGap_3(66, 66, 66)));
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($!jf_jScrollPane1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 84, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_jScrollPane2, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 527, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_5($!jf_jPanel1, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, 0, 445, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_jScrollPane2, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 445, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_jScrollPane1, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 445, JR.c('java::lang::Short').jsget_MAX_VALUE)).addContainerGap_0()));
    }
    method jButton2ActionPerformed_1($evt is copy) {
        self.updateOnPropertiesChange_0();
    }
    method columnsJTextFieldKeyPressed_1($evt is copy) {
    }
    method columnsJTextFieldKeyTyped_1($evt is copy) {
    }
    method columnsJTextFieldPropertyChange_1($evt is copy) {
    }
    method fudgeItJButtonActionPerformed_1($evt is copy) {
        self.updateImageWithFudgedImages_0();
    }
    method cellHeightJTextFieldActionPerformed_1($evt is copy) {
        self.updateOnPropertiesChange_0();
    }
    method cellWidthJTextFieldActionPerformed_1($evt is copy) {
        self.updateOnPropertiesChange_0();
    }
    method columnsJTextFieldActionPerformed_1($evt is copy) {
        self.updateOnPropertiesChange_0();
    }
    method rowsJTextFieldActionPerformed_1($evt is copy) {
        self.updateOnPropertiesChange_0();
    }
    method jButton1ActionPerformed_1($evt is copy) {
        {
            my $fileArray = $!jf_imageProcessorInput.getFiles_0();
            my $file = $fileArray[0];
            my $filePath = $file.getAbsolutePath_0();
            my $extensionIndex = $filePath.indexOf_1($!jf_imageStrings.jf_PNG_EXTENSION);
            $filePath = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($filePath.substring_2(0, $extensionIndex)).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_UNDERSCORE).appendint_1(JR.d2i($!jf_imageUnifierProperties.getColumns_0())).append_1('_By_').appendint_1(JR.d2i($!jf_imageUnifierProperties.getRows_0())).append_1('_Unified').append_1($!jf_imageStrings.jf_PNG_EXTENSION).toString_0();
            $!jf_logUtil.putF_3((JR.s('New File Path: ') ~ JR.s($filePath)), self, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $outputFile = JR.c('java::io::File').new.jinit_File_1($filePath);
            JR.c('org::allbinary::media::image::ImagePersistanceUtil').getInstance_0().saveWithBatik_2(JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFile_1($outputFile), $!jf_result);
            CATCH { default {
                my $jcaughtN86984 = JR.caught($_);
                if (JR.instanceOf($jcaughtN86984, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN86984;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'jButton1ActionPerformed', $e);
                } else {
                    JR.throw($jcaughtN86984);
                }
            } }
        }
    }
    method downJButtonActionPerformed_1($evt is copy) {
        my $index = $!jf_imageJList.getSelectedIndex_0();
        my $defaultListModel = $!jf_imageJList.getModel_0();
        if ((($index >= 0) && (JR.i32($index + 1) < $defaultListModel.size_0()))) {
            my $indexedImageIcon = $defaultListModel.remove_1($index);
            $defaultListModel.insertElementAt_2($indexedImageIcon, JR.i32($index + 1));
            $!jf_imageJList.setSelectedIndex_1(JR.i32($index + 1));
            self.updateImage_0();
        }
    }
    method upJButtonActionPerformed_1($evt is copy) {
        my $index = $!jf_imageJList.getSelectedIndex_0();
        if (($index > 0)) {
            my $defaultListModel = $!jf_imageJList.getModel_0();
            my $indexedImageIcon = $defaultListModel.remove_1($index);
            $defaultListModel.insertElementAt_2($indexedImageIcon, JR.i32($index - 1));
            $!jf_imageJList.setSelectedIndex_1(JR.i32($index - 1));
            self.updateImage_0();
        }
    }
    method jButtonOrderActionPerformed_1($evt is copy) {
        my $defaultListModel = $!jf_imageJList.getModel_0();
        my $size = $defaultListModel.size_0();
        my $last = JR.i32($size - 1);
        {
            my $index = $last;
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $indexedImageIcon = $defaultListModel.remove_1($last);
            $defaultListModel.insertElementAt_2($indexedImageIcon, JR.i32($last - $index));
        }
        }
        if (($size > 0)) {
            $!jf_imageJList.setSelectedIndex_1(0);
            self.updateImage_0();
        }
    }
    method getImageProcessorInput_0() {
        return $!jf_imageProcessorInput;
    }
    method setImageProcessorInput_1($imageProcessorInput is copy) {
        $!jf_imageProcessorInput = $imageProcessorInput;
        self.init_0();
    }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButton1ActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.upJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.downJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.fudgeItJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.columnsJTextFieldActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 is java::lang::Object does java::beans::PropertyChangeListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method propertyChange_1($evt is copy) {
            $!jf_jouter.columnsJTextFieldPropertyChange_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 is java::awt::event::KeyAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 = True;
        java::awt::event::KeyAdapter.jclinit;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_KeyAdapter_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method keyPressed_1($evt is copy) {
            $!jf_jouter.columnsJTextFieldKeyPressed_1($evt);
        }
        method keyTyped_1($evt is copy) {
            $!jf_jouter.columnsJTextFieldKeyTyped_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.rowsJTextFieldActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.cellWidthJTextFieldActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.cellHeightJTextFieldActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButton2ActionPerformed_1($evt);
        }
}

class org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 or org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12;
        $jci_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 = True;
    }

    method initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12() {
        self;
    }
        method jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.jButtonOrderActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::image::gui::ImageUnifierJPanel', org::allbinary::image::gui::ImageUnifierJPanel);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11);
JR.register('org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12', org::allbinary::image::gui::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12);

