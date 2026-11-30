# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::ActionListener;
need java::awt::event::ActionListener;
my $jci_ColorAtActionScriptConditionJPanel;
my $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1;
my $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2;

class org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_colorAtActionScriptConditionInterface is rw = Any;
    has $.jf_blueJLabel is rw = Any;
    has $.jf_colorAtActionJButton is rw = Any;
    has $.jf_colorAtActionJDialog is rw = Any;
    has $.jf_colorAtXJTextField is rw = Any;
    has $.jf_colorAtYJTextField is rw = Any;
    has $.jf_colorRangeJLabel is rw = Any;
    has $.jf_greenJLabel is rw = Any;
    has $.jf_jLabel1 is rw = Any;
    has $.jf_locationJLabel is rw = Any;
    has $.jf_maxBlueJTextField is rw = Any;
    has $.jf_maxGreenJTextField is rw = Any;
    has $.jf_maxJLabel is rw = Any;
    has $.jf_maxRedJTextField is rw = Any;
    has $.jf_minBlueJTextField is rw = Any;
    has $.jf_minGreenJTextField is rw = Any;
    has $.jf_minJLabel is rw = Any;
    has $.jf_minRedJTextField is rw = Any;
    has $.jf_okJButton is rw = Any;
    has $.jf_redJLabel is rw = Any;
    has $.jf_titleJLabel is rw = Any;
    has $.jf_xJLabel is rw = Any;
    has $.jf_yJLabel is rw = Any;

    submethod TWEAK() { $jci_ColorAtActionScriptConditionJPanel or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel.jclinit; }

    method jclinit() {
        return if $jci_ColorAtActionScriptConditionJPanel;
        $jci_ColorAtActionScriptConditionJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ColorAtActionScriptConditionJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ColorAtActionScriptConditionJPanel_1($colorAtActionScriptConditionInterface is copy) {
        self.jinit_JPanel_0();
        self.initFields_ColorAtActionScriptConditionJPanel();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.initComponents_0();
        $!jf_colorAtActionScriptConditionInterface = $colorAtActionScriptConditionInterface;
        self.set_0();
        self;
    }
    method set_0() {
        my $colorRangeInterface = $!jf_colorAtActionScriptConditionInterface.getColorRangeInterface_0();
        self.getMinRedJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($colorRangeInterface.getMinRed_0()));
        self.getMaxRedJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($colorRangeInterface.getMaxRed_0()));
        self.getMinGreenJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($colorRangeInterface.getMinGreen_0()));
        self.getMaxGreenJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($colorRangeInterface.getMaxGreen_0()));
        self.getMinBlueJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($colorRangeInterface.getMinBlue_0()));
        self.getMaxBlueJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($colorRangeInterface.getMaxBlue_0()));
        self.getColorAtXJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($!jf_colorAtActionScriptConditionInterface.getPoint_0().jf_x));
        self.getColorAtYJTextField_0().setText_1(JR.c('java::lang::Integer').toString_1($!jf_colorAtActionScriptConditionInterface.getPoint_0().jf_y));
        $!jf_colorAtActionScriptConditionInterface.log_0();
    }
    method update_0() {
        my $colorRangeInterface = $!jf_colorAtActionScriptConditionInterface.getColorRangeInterface_0();
        $colorRangeInterface.setMinRed_1(JR.c('java::lang::Integer').valueOf_1(self.getMinRedJTextField_0().getText_0()).intValue_0());
        $colorRangeInterface.setMaxRed_1(JR.c('java::lang::Integer').valueOf_1(self.getMaxRedJTextField_0().getText_0()).intValue_0());
        $colorRangeInterface.setMinGreen_1(JR.c('java::lang::Integer').valueOf_1(self.getMinGreenJTextField_0().getText_0()).intValue_0());
        $colorRangeInterface.setMaxGreen_1(JR.c('java::lang::Integer').valueOf_1(self.getMaxGreenJTextField_0().getText_0()).intValue_0());
        $colorRangeInterface.setMinBlue_1(JR.c('java::lang::Integer').valueOf_1(self.getMinBlueJTextField_0().getText_0()).intValue_0());
        $colorRangeInterface.setMaxBlue_1(JR.c('java::lang::Integer').valueOf_1(self.getMaxBlueJTextField_0().getText_0()).intValue_0());
        my $xString = self.getColorAtXJTextField_0().getText_0();
        if (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($xString)) && JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($xString))) {
            $!jf_colorAtActionScriptConditionInterface.getPoint_0().jf_x = JR.c('java::lang::Integer').parseInt_1($xString);
        }
        my $yString = self.getColorAtYJTextField_0().getText_0();
        if (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($yString)) && JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($yString))) {
            $!jf_colorAtActionScriptConditionInterface.getPoint_0().jf_y = JR.c('java::lang::Integer').parseInt_1($xString);
        }
        $!jf_colorAtActionScriptConditionInterface.log_0();
    }
    method getColorAtXJTextField_0() {
        return $!jf_colorAtXJTextField;
    }
    method setColorAtXJTextField_1($colorAtXJTextField is copy) {
        $!jf_colorAtXJTextField = $colorAtXJTextField;
    }
    method getColorAtYJTextField_0() {
        return $!jf_colorAtYJTextField;
    }
    method setColorAtYJTextField_1($colorAtYJTextField is copy) {
        $!jf_colorAtYJTextField = $colorAtYJTextField;
    }
    method getMaxBlueJTextField_0() {
        return $!jf_maxBlueJTextField;
    }
    method setMaxBlueJTextField_1($maxBlueJTextField is copy) {
        $!jf_maxBlueJTextField = $maxBlueJTextField;
    }
    method getMaxGreenJTextField_0() {
        return $!jf_maxGreenJTextField;
    }
    method setMaxGreenJTextField_1($maxGreenJTextField is copy) {
        $!jf_maxGreenJTextField = $maxGreenJTextField;
    }
    method getMaxRedJTextField_0() {
        return $!jf_maxRedJTextField;
    }
    method setMaxRedJTextField_1($maxRedJTextField is copy) {
        $!jf_maxRedJTextField = $maxRedJTextField;
    }
    method getMinBlueJTextField_0() {
        return $!jf_minBlueJTextField;
    }
    method setMinBlueJTextField_1($minBlueJTextField is copy) {
        $!jf_minBlueJTextField = $minBlueJTextField;
    }
    method getMinGreenJTextField_0() {
        return $!jf_minGreenJTextField;
    }
    method setMinGreenJTextField_1($minGreenJTextField is copy) {
        $!jf_minGreenJTextField = $minGreenJTextField;
    }
    method getMinRedJTextField_0() {
        return $!jf_minRedJTextField;
    }
    method setMinRedJTextField_1($minRedJTextField is copy) {
        $!jf_minRedJTextField = $minRedJTextField;
    }
    method getYJLabel_0() {
        return $!jf_yJLabel;
    }
    method setYJLabel_1($yJLabel is copy) {
        $!jf_yJLabel = $yJLabel;
    }
    method getColorAtActionJDialog_0() {
        return $!jf_colorAtActionJDialog;
    }
    method setColorAtActionJDialog_1($colorAtActionJDialog is copy) {
        $!jf_colorAtActionJDialog = $colorAtActionJDialog;
    }
    method initComponents_0() {
        $!jf_colorAtActionJDialog = JR.c('javax::swing::JDialog').new.jinit_JDialog_0();
        $!jf_titleJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_locationJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_colorAtXJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_xJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_yJLabel = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_colorAtYJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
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
        $!jf_colorAtActionJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_colorAtActionJDialog.setMinimumSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(350, 250));
        $!jf_titleJLabel.setText_1('              Color At Action Options            ');
        $!jf_locationJLabel.setText_1('Location:');
        $!jf_xJLabel.setText_1('X:');
        $!jf_yJLabel.setText_1('Y:');
        $!jf_colorRangeJLabel.setText_1('Color Range');
        $!jf_redJLabel.setText_1('Red:');
        $!jf_minJLabel.setText_1('Minimum');
        $!jf_maxJLabel.setText_1('Maximum');
        $!jf_greenJLabel.setText_1('Green:');
        $!jf_blueJLabel.setText_1('Blue:');
        $!jf_okJButton.setText_1('OK');
        $!jf_okJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1').new.jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1(self));
        my $colorAtActionJDialogLayout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1($!jf_colorAtActionJDialog.getContentPane_0());
        $!jf_colorAtActionJDialog.getContentPane_0().setLayout_1($colorAtActionJDialogLayout);
        $colorAtActionJDialogLayout.setHorizontalGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_1($!jf_okJButton).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, False).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_1($!jf_blueJLabel).addComponent_1($!jf_greenJLabel).addComponent_1($!jf_redJLabel).addComponent_1($!jf_colorRangeJLabel)).addGap_3(29, 29, 29)).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_locationJLabel).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_xJLabel).addGap_3(18, 18, 18))).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addComponent_4($!jf_minBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 40, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_minGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 40, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_minJLabel, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_minRedJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 40, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_4($!jf_colorAtXJTextField, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 40, JR.c('java::lang::Short').jsget_MAX_VALUE)).addGap_3(16, 16, 16))).addGap_3(6, 6, 6).addComponent_1($!jf_yJLabel).addGap_3(24, 24, 24).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_5($!jf_maxJLabel, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('java::lang::Short').jsget_MAX_VALUE).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, $colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(1, 1, 1).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, False).addComponent_2($!jf_maxBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING).addComponent_5($!jf_maxRedJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 43, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_5($!jf_maxGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, 43, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))).addComponent_5($!jf_colorAtYJTextField, JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, 44, JR.c('java::lang::Short').jsget_MAX_VALUE)).addGap_3(22, 22, 22)).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1($!jf_titleJLabel).addGap_3(33, 33, 33)))));
        $colorAtActionJDialogLayout.setVerticalGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_titleJLabel).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(15, 15, 15).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_xJLabel).addComponent_1($!jf_locationJLabel).addComponent_4($!jf_colorAtXJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_yJLabel)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_minJLabel).addComponent_1($!jf_colorRangeJLabel)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_4($!jf_minRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addComponent_1($!jf_redJLabel)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_greenJLabel).addComponent_4($!jf_minGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_blueJLabel).addComponent_4($!jf_minBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE)).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 17, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_okJButton)).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(14, 14, 14).addComponent_4($!jf_colorAtYJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_1($!jf_maxJLabel).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_maxRedJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_maxGreenJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE).addPreferredGap_1(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED).addComponent_4($!jf_maxBlueJTextField, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE, JR.c('javax::swing::GroupLayout').jsget_DEFAULT_SIZE, JR.c('javax::swing::GroupLayout').jsget_PREFERRED_SIZE))).addContainerGap_0()));
        self.setPreferredSize_1(JR.c('java::awt::Dimension').new.jinit_Dimension_2(100, 0));
        $!jf_colorAtActionJButton.setText_1('Edit');
        $!jf_colorAtActionJButton.addActionListener_1(JR.c('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2').new.jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1(self));
        $!jf_jLabel1.setText_1('Color At:');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($!jf_jLabel1).addPreferredGap_3(JR.c('javax::swing::LayoutStyle').jsget_ComponentPlacement.jf_RELATED, 15, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_colorAtActionJButton)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_BASELINE).addComponent_1($!jf_jLabel1).addComponent_1($!jf_colorAtActionJButton)));
    }
    method okJButtonActionPerformed_1($evt is copy) {
        self.update_0();
        self.getColorAtActionJDialog_0().setVisible_1(False);
    }
    method colorAtActionJButtonActionPerformed_1($evt is copy) {
        self.getColorAtActionJDialog_0().setVisible_1(True);
    }
}

class org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1;
        $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 = True;
    }

    method initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.okJButtonActionPerformed_1($evt);
        }
}

class org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 is java::lang::Object does java::awt::event::ActionListener {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2;
        $jci_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 = True;
    }

    method initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_Object_0();
            self.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method actionPerformed_1($evt is copy) {
            $!jf_jouter.colorAtActionJButtonActionPerformed_1($evt);
        }
}


JR.register('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel', org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel);
JR.register('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1', org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1);
JR.register('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2', org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2);

