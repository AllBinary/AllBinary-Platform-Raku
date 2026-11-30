# Generated Code Do Not Modify
# package org.allbinary.image.gui
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::gui::ImageIcon;
my $jci_ImageIconUnique;

class org::allbinary::image::gui::ImageIconUnique is org::allbinary::image::gui::ImageIcon {
    has $.jf_id is rw = 0;

    submethod TWEAK() { $jci_ImageIconUnique or org::allbinary::image::gui::ImageIconUnique.jclinit; }

    method jclinit() {
        return if $jci_ImageIconUnique;
        $jci_ImageIconUnique = True;
        org::allbinary::image::gui::ImageIcon.jclinit;
    }

    method initFields_ImageIconUnique() {
        self;
    }
    method jinit_ImageIconUnique_2($bufferedImage is copy, $index is copy) {
        self.jinit_ImageIcon_1($bufferedImage);
        self.initFields_ImageIconUnique();
        self.setId_1($index);
        self;
    }
    method getId_0() {
        return $!jf_id;
    }
    method setId_1($id is copy) {
        $!jf_id = $id;
    }
}


JR.register('org::allbinary::image::gui::ImageIconUnique', org::allbinary::image::gui::ImageIconUnique);

