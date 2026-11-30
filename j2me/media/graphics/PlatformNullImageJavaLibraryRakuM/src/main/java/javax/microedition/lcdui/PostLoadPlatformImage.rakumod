# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::PlatformImage;
my $jci_PostLoadPlatformImage;
my $jsf_PostLoadPlatformImage__instance = Any;

class javax::microedition::lcdui::PostLoadPlatformImage is javax::microedition::lcdui::PlatformImage {

    submethod TWEAK() { $jci_PostLoadPlatformImage or javax::microedition::lcdui::PostLoadPlatformImage.jclinit; }

    method jclinit() {
        return if $jci_PostLoadPlatformImage;
        $jci_PostLoadPlatformImage = True;
        javax::microedition::lcdui::PlatformImage.jclinit;
        $jsf_PostLoadPlatformImage__instance = JR.c('javax::microedition::lcdui::PostLoadPlatformImage').new.jinit_PostLoadPlatformImage_0();
    }
    method jsget_instance() is rw { $jci_PostLoadPlatformImage or javax::microedition::lcdui::PostLoadPlatformImage.jclinit; $jsf_PostLoadPlatformImage__instance }

    method initFields_PostLoadPlatformImage() {
        self;
    }

    method jinit_PostLoadPlatformImage_0() {
        self.jinit_PlatformImage_0();
        self.initFields_PostLoadPlatformImage();
        self;
    }
    method getInstance_0() {
        $jci_PostLoadPlatformImage or javax::microedition::lcdui::PostLoadPlatformImage.jclinit;
        return $jsf_PostLoadPlatformImage__instance;
    }
}


JR.register('javax::microedition::lcdui::PostLoadPlatformImage', javax::microedition::lcdui::PostLoadPlatformImage);

