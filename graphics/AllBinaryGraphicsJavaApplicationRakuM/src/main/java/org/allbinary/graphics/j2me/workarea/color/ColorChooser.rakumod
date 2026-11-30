# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.color
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_ColorChooser;

class org::allbinary::graphics::j2me::workarea::color::ColorChooser is javax::swing::JPanel {
    has $.jf_jColorChooser1 is rw = Any;

    submethod TWEAK() { $jci_ColorChooser or org::allbinary::graphics::j2me::workarea::color::ColorChooser.jclinit; }

    method jclinit() {
        return if $jci_ColorChooser;
        $jci_ColorChooser = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ColorChooser() {
        self;
    }
    method jinit_ColorChooser_0() {
        self.jinit_JPanel_0();
        self.initFields_ColorChooser();
        self.initComponents_0();
        self;
    }
    method initComponents_0() {
        $!jf_jColorChooser1 = JR.c('javax::swing::JColorChooser').new.jinit_JColorChooser_0();
        self.setLayout_1(JR.c('java::awt::BorderLayout').new.jinit_BorderLayout_0());
        self.add_2($!jf_jColorChooser1, JR.c('java::awt::BorderLayout').jsget_CENTER);
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::color::ColorChooser', org::allbinary::graphics::j2me::workarea::color::ColorChooser);

