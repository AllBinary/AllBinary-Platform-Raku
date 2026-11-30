# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullImage;
my $jsf_NullImage__NULL_IMAGE_ARRAY = Any;
my $jsf_NullImage__NULL_IMAGE = Any;

class javax::microedition::lcdui::NullImage is java::lang::Object {

    submethod TWEAK() { $jci_NullImage or javax::microedition::lcdui::NullImage.jclinit; }

    method jclinit() {
        return if $jci_NullImage;
        $jci_NullImage = True;
        $jsf_NullImage__NULL_IMAGE_ARRAY = JR.newArray(0, Any);
        $jsf_NullImage__NULL_IMAGE = JR.c('javax::microedition::lcdui::Image').new.jinit_Image_0();
    }
    method jsget_NULL_IMAGE_ARRAY() is rw { $jci_NullImage or javax::microedition::lcdui::NullImage.jclinit; $jsf_NullImage__NULL_IMAGE_ARRAY }
    method jsget_NULL_IMAGE() is rw { $jci_NullImage or javax::microedition::lcdui::NullImage.jclinit; $jsf_NullImage__NULL_IMAGE }

    method initFields_NullImage() {
        self;
    }

    method jinit_NullImage_0() {
        self.jinit_Object_0();
        self.initFields_NullImage();
        self;
    }
}


JR.register('javax::microedition::lcdui::NullImage', javax::microedition::lcdui::NullImage);

