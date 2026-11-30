# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
need java::awt::event::MouseAdapter;
my $jci_ToolJPanel;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_1;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_2;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_3;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_4;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_5;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_6;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_7;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_8;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_9;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_10;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_11;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_12;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_13;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_14;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_15;
my $jci_ToolJPanel_ToolJPanel_Anon_initComponents_16;

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel is javax::swing::JPanel {
    has $.jf_arcJButton is rw = Any;
    has $.jf_charJButton is rw = Any;
    has $.jf_colorJList is rw = Any;
    has $.jf_colorJPanel is rw = Any;
    has $.jf_dottedArcJButton is rw = Any;
    has $.jf_dottedFillArcJButton is rw = Any;
    has $.jf_dottedFillRectJButton is rw = Any;
    has $.jf_dottedFillRountRectJButton is rw = Any;
    has $.jf_dottedLineJButton is rw = Any;
    has $.jf_dottedRectButton is rw = Any;
    has $.jf_fillArcJButton is rw = Any;
    has $.jf_fillRectJButton is rw = Any;
    has $.jf_fillRoundRectJButton is rw = Any;
    has $.jf_imageJButton is rw = Any;
    has $.jf_lineJButton is rw = Any;
    has $.jf_rectJButton is rw = Any;
    has $.jf_roundRectJButton is rw = Any;
    has $.jf_stringJButton is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel;
        $jci_ToolJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ToolJPanel() {
        self;
    }
    method jinit_ToolJPanel_0() {
        self.jinit_JPanel_0();
        self.initFields_ToolJPanel();
        self.initComponents_0();
        self;
    }
    method initComponents_0() {
        $!jf_lineJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_rectJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_arcJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_stringJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_charJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_roundRectJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_imageJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_fillArcJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_fillRectJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_fillRoundRectJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_dottedLineJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_dottedRectButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_dottedArcJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_dottedFillRectJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_dottedFillArcJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_dottedFillRountRectJButton = JR.c('javax::swing::JButton').new.jinit_JButton_0();
        $!jf_colorJPanel = JR.c('javax::swing::JPanel').new.jinit_JPanel_0();
        $!jf_colorJList = JR.c('javax::swing::JList').new.jinit_JList_0();
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(17, 1));
        $!jf_lineJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_lineJButton.setText_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').getStaticName_0());
        $!jf_lineJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_1').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_1_1(self));
        self.add_1($!jf_lineJButton);
        $!jf_rectJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_rectJButton.setText_1('Rect');
        $!jf_rectJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_2').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_2_1(self));
        self.add_1($!jf_rectJButton);
        $!jf_arcJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_arcJButton.setText_1('Arc');
        $!jf_arcJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_3').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_3_1(self));
        self.add_1($!jf_arcJButton);
        $!jf_stringJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_stringJButton.setText_1('String');
        $!jf_stringJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_4').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_4_1(self));
        self.add_1($!jf_stringJButton);
        $!jf_charJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_charJButton.setText_1('Char');
        $!jf_charJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_5').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_5_1(self));
        self.add_1($!jf_charJButton);
        $!jf_roundRectJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_roundRectJButton.setText_1('Round Rect');
        $!jf_roundRectJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_6').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_6_1(self));
        self.add_1($!jf_roundRectJButton);
        $!jf_imageJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_imageJButton.setText_1('Image');
        $!jf_imageJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_7').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_7_1(self));
        self.add_1($!jf_imageJButton);
        $!jf_fillArcJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_fillArcJButton.setText_1('Fill Arc');
        $!jf_fillArcJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_8').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_8_1(self));
        self.add_1($!jf_fillArcJButton);
        $!jf_fillRectJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_fillRectJButton.setText_1('Fill Rect');
        $!jf_fillRectJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_9').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_9_1(self));
        self.add_1($!jf_fillRectJButton);
        $!jf_fillRoundRectJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_fillRoundRectJButton.setText_1('Fill Rnd Rect');
        $!jf_fillRoundRectJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_10').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_10_1(self));
        self.add_1($!jf_fillRoundRectJButton);
        $!jf_dottedLineJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_dottedLineJButton.setText_1('Dot Line');
        $!jf_dottedLineJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_11').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_11_1(self));
        self.add_1($!jf_dottedLineJButton);
        $!jf_dottedRectButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_dottedRectButton.setText_1('Dot Rect');
        $!jf_dottedRectButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_12').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_12_1(self));
        self.add_1($!jf_dottedRectButton);
        $!jf_dottedArcJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_dottedArcJButton.setText_1('Dot Arc');
        $!jf_dottedArcJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_13').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_13_1(self));
        self.add_1($!jf_dottedArcJButton);
        $!jf_dottedFillRectJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_dottedFillRectJButton.setText_1('Dot Fill Rect');
        $!jf_dottedFillRectJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_14').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_14_1(self));
        self.add_1($!jf_dottedFillRectJButton);
        $!jf_dottedFillArcJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_dottedFillArcJButton.setText_1('Dot Fill Arc');
        $!jf_dottedFillArcJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_15').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_15_1(self));
        self.add_1($!jf_dottedFillArcJButton);
        $!jf_dottedFillRountRectJButton.setFont_1(JR.c('java::awt::Font').new.jinit_Font_3('Dialog', 0, 10));
        $!jf_dottedFillRountRectJButton.setText_1('Dot Fill Rnd Rect');
        $!jf_dottedFillRountRectJButton.addMouseListener_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_16').new.jinit_ToolJPanel_ToolJPanel_Anon_initComponents_16_1(self));
        self.add_1($!jf_dottedFillRountRectJButton);
        $!jf_colorJPanel.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
        $!jf_colorJPanel.add_1($!jf_colorJList);
        self.add_1($!jf_colorJPanel);
    }
    method dottedFillRountRectJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_dottedFillRountRectJButton.getText_0());
    }
    method dottedFillArcJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_dottedFillArcJButton.getText_0());
    }
    method dottedFillRectJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_dottedFillRectJButton.getText_0());
    }
    method dottedArcJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_dottedArcJButton.getText_0());
    }
    method dottedRectButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_dottedRectButton.getText_0());
    }
    method dottedLineJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_dottedLineJButton.getText_0());
    }
    method fillRoundRectJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_fillRoundRectJButton.getText_0());
    }
    method fillRectJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_fillRectJButton.getText_0());
    }
    method fillArcJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_fillArcJButton.getText_0());
    }
    method imageJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_imageJButton.getText_0());
    }
    method roundRectJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_roundRectJButton.getText_0());
    }
    method charJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_charJButton.getText_0());
    }
    method stringJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_stringJButton.getText_0());
    }
    method arcJButtonMousePressed_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_arcJButton.getText_0());
    }
    method rectJButtonMouseClicked_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_rectJButton.getText_0());
    }
    method lineJButtonMouseClicked_1($evt is copy) {
        JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().setSelectedTool_1($!jf_lineJButton.getText_0());
    }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_1 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_1 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_1.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_1;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_1 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_1() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_1_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_1();
            $!jf_jouter = $jouter;
            self;
        }
        method mouseClicked_1($evt is copy) {
            $!jf_jouter.lineJButtonMouseClicked_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_2 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_2 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_2.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_2;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_2 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_2() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_2_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_2();
            $!jf_jouter = $jouter;
            self;
        }
        method mouseClicked_1($evt is copy) {
            $!jf_jouter.rectJButtonMouseClicked_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_3 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_3 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_3.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_3;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_3 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_3() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_3_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_3();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.arcJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_4 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_4 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_4.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_4;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_4 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_4() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_4_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_4();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.stringJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_5 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_5 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_5.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_5;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_5 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_5() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_5_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_5();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.charJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_6 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_6 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_6.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_6;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_6 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_6() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_6_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_6();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.roundRectJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_7 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_7 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_7.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_7;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_7 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_7() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_7_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_7();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.imageJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_8 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_8 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_8.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_8;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_8 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_8() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_8_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_8();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.fillArcJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_9 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_9 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_9.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_9;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_9 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_9() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_9_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_9();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.fillRectJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_10 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_10 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_10.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_10;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_10 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_10() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_10_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_10();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.fillRoundRectJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_11 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_11 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_11.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_11;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_11 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_11() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_11_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_11();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.dottedLineJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_12 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_12 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_12.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_12;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_12 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_12() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_12_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_12();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.dottedRectButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_13 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_13 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_13.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_13;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_13 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_13() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_13_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_13();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.dottedArcJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_14 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_14 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_14.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_14;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_14 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_14() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_14_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_14();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.dottedFillRectJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_15 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_15 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_15.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_15;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_15 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_15() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_15_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_15();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.dottedFillArcJButtonMousePressed_1($evt);
        }
}

class org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_16 is java::awt::event::MouseAdapter {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_ToolJPanel_ToolJPanel_Anon_initComponents_16 or org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_16.jclinit; }

    method jclinit() {
        return if $jci_ToolJPanel_ToolJPanel_Anon_initComponents_16;
        $jci_ToolJPanel_ToolJPanel_Anon_initComponents_16 = True;
        java::awt::event::MouseAdapter.jclinit;
    }

    method initFields_ToolJPanel_ToolJPanel_Anon_initComponents_16() {
        self;
    }
        method jinit_ToolJPanel_ToolJPanel_Anon_initComponents_16_1($jouter is copy) {
            self.jinit_MouseAdapter_0();
            self.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_16();
            $!jf_jouter = $jouter;
            self;
        }
        method mousePressed_1($evt is copy) {
            $!jf_jouter.dottedFillRountRectJButtonMousePressed_1($evt);
        }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_1', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_1);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_2', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_2);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_3', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_3);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_4', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_4);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_5', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_5);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_6', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_6);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_7', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_7);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_8', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_8);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_9', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_9);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_10', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_10);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_11', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_11);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_12', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_12);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_13', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_13);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_14', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_14);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_15', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_15);
JR.register('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_16', org::allbinary::graphics::j2me::workarea::tools::ToolJPanel_ToolJPanel_Anon_initComponents_16);

