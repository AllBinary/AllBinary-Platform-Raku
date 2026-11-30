# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::PlatformImage;
my $jci_PreLoadPlatformImage;
my $jsf_PreLoadPlatformImage__instance = Any;

class javax::microedition::lcdui::PreLoadPlatformImage is javax::microedition::lcdui::PlatformImage {

    submethod TWEAK() { $jci_PreLoadPlatformImage or javax::microedition::lcdui::PreLoadPlatformImage.jclinit; }

    method jclinit() {
        return if $jci_PreLoadPlatformImage;
        $jci_PreLoadPlatformImage = True;
        javax::microedition::lcdui::PlatformImage.jclinit;
        $jsf_PreLoadPlatformImage__instance = JR.c('javax::microedition::lcdui::PreLoadPlatformImage').new.jinit_PreLoadPlatformImage_0();
    }
    method jsget_instance() is rw { $jci_PreLoadPlatformImage or javax::microedition::lcdui::PreLoadPlatformImage.jclinit; $jsf_PreLoadPlatformImage__instance }

    method initFields_PreLoadPlatformImage() {
        self;
    }

    method jinit_PreLoadPlatformImage_0() {
        self.jinit_PlatformImage_0();
        self.initFields_PreLoadPlatformImage();
        self;
    }
    method getInstance_0() {
        $jci_PreLoadPlatformImage or javax::microedition::lcdui::PreLoadPlatformImage.jclinit;
        return $jsf_PreLoadPlatformImage__instance;
    }
}


JR.register('javax::microedition::lcdui::PreLoadPlatformImage', javax::microedition::lcdui::PreLoadPlatformImage);

