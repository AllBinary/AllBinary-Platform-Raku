# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
my $jci_ImageJPanel;

class org::allbinary::image::gui::ImageJPanel is javax::swing::JPanel {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_canvasStrings is rw = Any;
    has $.jf_isDrawn is rw = False;
    has $.jf_bufferedImage is rw = Any;

    submethod TWEAK() { $jci_ImageJPanel or org::allbinary::image::gui::ImageJPanel.jclinit; }

    method jclinit() {
        return if $jci_ImageJPanel;
        $jci_ImageJPanel = True;
        javax::swing::JPanel.jclinit;
    }

    method initFields_ImageJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_isDrawn = False;
        self;
    }
    method jinit_ImageJPanel_1($bufferedImage is copy) {
        self.jinit_JPanel_0();
        self.initFields_ImageJPanel();
        self.initComponents_0();
        $!jf_bufferedImage = $bufferedImage;
        self.setSize_2($!jf_bufferedImage.getWidth_1(Any), $!jf_bufferedImage.getHeight_1(Any));
        self;
    }
    method paint_1($graphics is copy) {
        if ((!$!jf_isDrawn)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_canvasStrings.jf_PAINT);
            $graphics.drawImage_6($!jf_bufferedImage, 0, 0, $!jf_bufferedImage.getWidth_1(Any), $!jf_bufferedImage.getHeight_1(Any), Any);
            $!jf_isDrawn = True;
        }
    }
    method initComponents_0() {
        my $layout = JR.c('javax::swing::GroupLayout').new.jinit_GroupLayout_1(self);
        self.setLayout_1($layout);
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 400, JR.c('java::lang::Short').jsget_MAX_VALUE));
        $layout.setVerticalGroup_1($layout.createParallelGroup_1(JR.c('javax::swing::GroupLayout').jsget_Alignment.jf_LEADING).addGap_3(0, 300, JR.c('java::lang::Short').jsget_MAX_VALUE));
    }
}


JR.register('org::allbinary::image::gui::ImageJPanel', org::allbinary::image::gui::ImageJPanel);

