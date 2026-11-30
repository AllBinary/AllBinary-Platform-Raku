# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_ImageAnalysisResultsJPanel;

class org::allbinary::image::gui::ImageAnalysisResultsJPanel is javax::swing::JPanel {
    has $.jf_avgBlueJTextField is rw = Any;
    has $.jf_avgGreenJTextField is rw = Any;
    has $.jf_avgRedJTextField is rw = Any;
    has $.jf_jComboBox1 is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_jLabel10 is rw = Any;
    has $.jf_jLabel11 is rw = Any;
    has $.jf_jLabel12 is rw = Any;
    has $.jf_jLabel13 is rw = Any;
    has $.jf_jLabel2 is rw = Any;
    has $.jf_jLabel3 is rw = Any;
    has $.jf_jLabel4 is rw = Any;
    has $.jf_jLabel5 is rw = Any;
    has $.jf_jLabel6 is rw = Any;
    has $.jf_jLabel7 is rw = Any;
    has $.jf_jLabel8 is rw = Any;
    has $.jf_jLabel9 is rw = Any;
    has $.jf_matchingPixelsJTextField is rw = Any;
    has $.jf_maxBlueJTextField is rw = Any;
    has $.jf_maxGreenJTextField is rw = Any;
    has $.jf_maxRedJTextField is rw = Any;
    has $.jf_minBlueJTextField is rw = Any;
    has $.jf_minGreenJTextField is rw = Any;
    has $.jf_minRedJTextField is rw = Any;
    has $.jf_percentMatchingJTextField is rw = Any;
    has $.jf_totalPixelsJTextField is rw = Any;

    submethod TWEAK() { $jci_ImageAnalysisResultsJPanel or org::allbinary::image::gui::ImageAnalysisResultsJPanel.jclinit; }

    method jclinit() {
        return if $jci_ImageAnalysisResultsJPanel;
        $jci_ImageAnalysisResultsJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ImageAnalysisResultsJPanel() {
        self;
    }
    method jinit_ImageAnalysisResultsJPanel_1($imageAnalysisResultsArray is copy) {
        self.jinit_JPanel_0();
        self.initFields_ImageAnalysisResultsJPanel();
        self.initComponents_0();
        my $imageAnalysisResults = $imageAnalysisResultsArray[0];
        self.updateImageColorRangeResults_1($imageAnalysisResults);
        self;
    }
    method initComponents_0() {
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel2 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel3 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_percentMatchingJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_totalPixelsJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_matchingPixelsJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jComboBox1 = JR.c('javax::swing::JComboBox').new.jinit_JComboBox_0();
        $!jf_jLabel4 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel5 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel6 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel7 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_avgRedJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_avgGreenJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_avgBlueJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_minGreenJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel8 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel9 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel10 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_minRedJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_minBlueJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel11 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel12 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel13 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_maxRedJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_maxGreenJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_maxBlueJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jLabel1.setText_1('Matching Pixels:');
        $!jf_jLabel2.setText_1('Total Pixels:');
        $!jf_jLabel3.setText_1('Percent Matching:');
        $!jf_percentMatchingJTextField.setEditable_1(False);
        $!jf_totalPixelsJTextField.setEditable_1(False);
        $!jf_matchingPixelsJTextField.setEditable_1(False);
        $!jf_jComboBox1.setModel_1(JR.c('javax::swing::DefaultComboBoxModel').new.jinit_DefaultComboBoxModel_1([JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ONE,]));
        $!jf_jComboBox1.setEnabled_1(False);
        $!jf_jLabel4.setText_1('Image:');
        $!jf_jLabel5.setText_1('Average Red:');
        $!jf_jLabel6.setText_1('Average Green:');
        $!jf_jLabel7.setText_1('Average Blue:');
        $!jf_avgRedJTextField.setEditable_1(False);
        $!jf_avgGreenJTextField.setEditable_1(False);
        $!jf_avgBlueJTextField.setEditable_1(False);
        $!jf_minGreenJTextField.setEditable_1(False);
        $!jf_jLabel8.setText_1('Min Red:');
        $!jf_jLabel9.setText_1('Min Green:');
        $!jf_jLabel10.setText_1('Min Blue:');
        $!jf_minRedJTextField.setEditable_1(False);
        $!jf_minBlueJTextField.setEditable_1(False);
        $!jf_jLabel11.setText_1('Max Red:');
        $!jf_jLabel12.setText_1('Max Green:');
        $!jf_jLabel13.setText_1('Max Blue:');
        $!jf_maxRedJTextField.setEditable_1(False);
        $!jf_maxGreenJTextField.setEditable_1(False);
        $!jf_maxBlueJTextField.setEditable_1(False);
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_jLabel3).addComponent_1($!jf_jLabel2).addComponent_1($!jf_jLabel1).addComponent_1($!jf_jLabel5).addComponent_1($!jf_jLabel6).addComponent_1($!jf_jLabel7).addComponent_1($!jf_jLabel4)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_jComboBox1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 81, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_avgBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 81, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_avgGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 81, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_avgRedJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 81, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_totalPixelsJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 81, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_percentMatchingJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 81, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_matchingPixelsJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 81, JR.c('java::lang::Short').jsget_MAX_VALUE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_jLabel12).addComponent_1($!jf_jLabel13).addComponent_1($!jf_jLabel8).addComponent_1($!jf_jLabel9).addComponent_1($!jf_jLabel10).addComponent_1($!jf_jLabel11)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_minRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 82, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_maxGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 82, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_minGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 82, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_minBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 82, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_maxRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 82, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_maxBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 82, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addContainerGap_2(18, JR.c('java::lang::Short').jsget_MAX_VALUE)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel4).addComponent_4($!jf_jComboBox1, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_4($!jf_matchingPixelsJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel8).addComponent_4($!jf_minRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel2).addComponent_4($!jf_totalPixelsJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel9).addComponent_4($!jf_minGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel3).addComponent_4($!jf_percentMatchingJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel10).addComponent_4($!jf_minBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel5).addComponent_4($!jf_avgRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel11).addComponent_4($!jf_maxRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel6).addComponent_4($!jf_avgGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_4($!jf_maxGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel12)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel7).addComponent_4($!jf_avgBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_jLabel13).addComponent_4($!jf_maxBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))));
    }
    method updateImageColorRangeResults_1($imageAnalysisResults is copy) {
        my $imageColorRangeResults = $imageAnalysisResults.getImageColorRangeResults_0();
        $!jf_matchingPixelsJTextField.setText_1($imageColorRangeResults.getMatchingPixelsChecked_0().toString_0());
        $!jf_totalPixelsJTextField.setText_1($imageColorRangeResults.getTotalPixelsChecked_0().toString_0());
        $!jf_percentMatchingJTextField.setText_1(JR.f32($imageColorRangeResults.getPercent_0()).toString_0());
        my $imageColorResults = $imageAnalysisResults.getImageColorResults_0();
        $!jf_avgRedJTextField.setText_1(JR.f32($imageColorResults.getColorAverage_0().getAvgRed_0()).toString_0());
        $!jf_avgGreenJTextField.setText_1(JR.f32($imageColorResults.getColorAverage_0().getAvgGreen_0()).toString_0());
        $!jf_avgBlueJTextField.setText_1(JR.f32($imageColorResults.getColorAverage_0().getAvgBlue_0()).toString_0());
        $!jf_minRedJTextField.setText_1($imageColorResults.getColorRange_0().getMinRed_0().toString_0());
        $!jf_minGreenJTextField.setText_1($imageColorResults.getColorRange_0().getMinGreen_0().toString_0());
        $!jf_minBlueJTextField.setText_1($imageColorResults.getColorRange_0().getMinBlue_0().toString_0());
        $!jf_maxRedJTextField.setText_1($imageColorResults.getColorRange_0().getMaxRed_0().toString_0());
        $!jf_maxGreenJTextField.setText_1($imageColorResults.getColorRange_0().getMaxGreen_0().toString_0());
        $!jf_maxBlueJTextField.setText_1($imageColorResults.getColorRange_0().getMaxBlue_0().toString_0());
    }
}


JR.register('org::allbinary::image::gui::ImageAnalysisResultsJPanel', org::allbinary::image::gui::ImageAnalysisResultsJPanel);

