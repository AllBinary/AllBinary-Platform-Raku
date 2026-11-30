# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_BlankModuleConfigurationJPanel;

class org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel is javax::swing::JPanel {
    has $.jf_jLabel1 is rw = Any;

    submethod TWEAK() { $jci_BlankModuleConfigurationJPanel or org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel.jclinit; }

    method jclinit() {
        return if $jci_BlankModuleConfigurationJPanel;
        $jci_BlankModuleConfigurationJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_BlankModuleConfigurationJPanel() {
        self;
    }
    method jinit_BlankModuleConfigurationJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_BlankModuleConfigurationJPanel();
        self.initComponents_0();
        self;
    }
    method initComponents_0() {
        $!jf_jLabel1 = JR.c('javax::swing::JLabel').new.jinit_JLabel_0();
        $!jf_jLabel1.setText_1('No Configuration Available');
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_2(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_TRAILING, $layout.createSequentialGroup_0().addContainerGap_2(231, JR.c('java::lang::Short').jsget_MAX_VALUE).addComponent_1($!jf_jLabel1).addGap_3(225, 225, 225)));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($!jf_jLabel1).addContainerGap_2(362, JR.c('java::lang::Short').jsget_MAX_VALUE)));
    }
}


JR.register('org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel', org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel);

