# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_MIDPUtil;
my $jsf_MIDPUtil__instance = Any;

class org::allbinary::MIDPUtil is java::lang::Object {

    submethod TWEAK() { $jci_MIDPUtil or org::allbinary::MIDPUtil.jclinit; }

    method jclinit() {
        return if $jci_MIDPUtil;
        $jci_MIDPUtil = True;
        $jsf_MIDPUtil__instance = JR.c('org::allbinary::MIDPUtil').new.jinit_MIDPUtil_0();
    }
    method jsget_instance() is rw { $jci_MIDPUtil or org::allbinary::MIDPUtil.jclinit; $jsf_MIDPUtil__instance }

    method initFields_MIDPUtil() {
        self;
    }

    method jinit_MIDPUtil_0() {
        self.jinit_Object_0();
        self.initFields_MIDPUtil();
        self;
    }
    method getInstance_0() {
        $jci_MIDPUtil or org::allbinary::MIDPUtil.jclinit;
        return $jsf_MIDPUtil__instance;
    }
    method createImageWH_2($width is copy, $height is copy) {
        return JR.c('javax::microedition::lcdui::Image').createImageWH_2($width, $height);
    }
    method createImageFromByteArray_3($imageData is copy, $imageOffset is copy, $imageLength is copy) {
        return JR.c('javax::microedition::lcdui::Image').createImageFromByteArray_3($imageData, $imageOffset, $imageLength);
    }
    method createImageFromInputStream_1($inputStream is copy) {
        return JR.c('javax::microedition::lcdui::Image').createImageFromInputStream_1($inputStream);
    }
    method createPlayerFromInputStream_2($inputStream is copy, $type is copy) {
        return JR.c('javax::microedition::media::Manager').createPlayerFromInputStream_2($inputStream, $type);
    }
    method appendItem_2($form is copy, $item is copy) {
        return $form.appendItem_1($item);
    }
}


JR.register('org::allbinary::MIDPUtil', org::allbinary::MIDPUtil);

