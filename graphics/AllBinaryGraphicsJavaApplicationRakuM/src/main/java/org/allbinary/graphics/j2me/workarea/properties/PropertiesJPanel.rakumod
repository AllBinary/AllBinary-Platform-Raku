# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.properties
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_PropertiesJPanel;

class org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel is javax::swing::JPanel {
    has $.jf_rotateJButton is rw = Any;
    has $.jf_copyVerticalJButton is rw = Any;
    has $.jf_leftJButton is rw = Any;
    has $.jf_rotateJPanel is rw = Any;
    has $.jf_angleJTextField is rw = Any;
    has $.jf_workAreaPropertiesJPanel is rw = Any;
    has $.jf_modifierJPanel is rw = Any;
    has $.jf_upJButton is rw = Any;
    has $.jf_jPanel8 is rw = Any;
    has $.jf_downJButton is rw = Any;
    has $.jf_jPanel7 is rw = Any;
    has $.jf_rightJButton is rw = Any;
    has $.jf_copyHorizontalJButton is rw = Any;

    submethod TWEAK() { $jci_PropertiesJPanel or org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel.jclinit; }

    method jclinit() {
        return if $jci_PropertiesJPanel;
        $jci_PropertiesJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_PropertiesJPanel() {
        self;
    }
    method jinit_PropertiesJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_PropertiesJPanel();
        self.initComponents_0();
        self;
    }
    method set_1($panel is copy) {
        $!jf_workAreaPropertiesJPanel.add_1($panel);
        self.repaint_0();
    }
    method initComponents_0() {
        $!jf_workAreaPropertiesJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_modifierJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_copyVerticalJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_copyHorizontalJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_rotateJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_rotateJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_angleJTextField = JR.c('javax::swing::JTextField').new.jinit_JTextField_0();
        $!jf_jPanel7 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_upJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_downJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_jPanel8 = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_leftJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_rightJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(2, 1));
        $!jf_workAreaPropertiesJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_0());
        self.add_1($!jf_workAreaPropertiesJPanel);
        $!jf_modifierJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(6, 0));
        $!jf_copyVerticalJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_copyVerticalJButton.setText_1('Copy Vertical');
        $!jf_modifierJPanel.add_1($!jf_copyVerticalJButton);
        $!jf_copyHorizontalJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_copyHorizontalJButton.setText_1('Copy Horizontal');
        $!jf_modifierJPanel.add_1($!jf_copyHorizontalJButton);
        $!jf_rotateJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 2));
        $!jf_rotateJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_rotateJButton.setText_1('Rotate');
        $!jf_rotateJPanel.add_1($!jf_rotateJButton);
        $!jf_angleJTextField.setText_1('Angle');
        $!jf_rotateJPanel.add_1($!jf_angleJTextField);
        $!jf_modifierJPanel.add_1($!jf_rotateJPanel);
        $!jf_jPanel7.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 2));
        $!jf_upJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_upJButton.setText_1('Up');
        $!jf_jPanel7.add_1($!jf_upJButton);
        $!jf_downJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_downJButton.setText_1('Down');
        $!jf_jPanel7.add_1($!jf_downJButton);
        $!jf_modifierJPanel.add_1($!jf_jPanel7);
        $!jf_jPanel8.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 2));
        $!jf_leftJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_leftJButton.setText_1('Left');
        $!jf_jPanel8.add_1($!jf_leftJButton);
        $!jf_rightJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_rightJButton.setText_1('Right');
        $!jf_jPanel8.add_1($!jf_rightJButton);
        $!jf_modifierJPanel.add_1($!jf_jPanel8);
        self.add_1($!jf_modifierJPanel);
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel', org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel);

