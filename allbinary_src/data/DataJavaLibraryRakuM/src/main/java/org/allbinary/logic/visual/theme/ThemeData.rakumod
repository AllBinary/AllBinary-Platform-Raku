# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThemeData;
my $jsf_ThemeData__instance = Any;

class org::allbinary::logic::visual::theme::ThemeData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_PATH is rw = Any;
    has $.jf_PREVIEW_IMAGE_NAME is rw = Any;
    has $.jf_PREVIEW_IMAGE_PATH is rw = Any;

    submethod TWEAK() { $jci_ThemeData or org::allbinary::logic::visual::theme::ThemeData.jclinit; }

    method jclinit() {
        return if $jci_ThemeData;
        $jci_ThemeData = True;
        $jsf_ThemeData__instance = JR.c('org::allbinary::logic::visual::theme::ThemeData').new.jinit_ThemeData_0();
    }
    method jsget_instance() is rw { $jci_ThemeData or org::allbinary::logic::visual::theme::ThemeData.jclinit; $jsf_ThemeData__instance }

    method initFields_ThemeData() {
        $!jf_NAME = 'THEME_NAME';
        $!jf_PATH = 'THEME_PATH';
        $!jf_PREVIEW_IMAGE_NAME = 'THEME_PREVIEW_IMAGE_NAME';
        $!jf_PREVIEW_IMAGE_PATH = 'THEME_PREVIEW_IMAGE_PATH';
        self;
    }
    method getInstance_0() {
        $jci_ThemeData or org::allbinary::logic::visual::theme::ThemeData.jclinit;
        return $jsf_ThemeData__instance;
    }
    method jinit_ThemeData_0() {
        self.jinit_Object_0();
        self.initFields_ThemeData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::theme::ThemeData', org::allbinary::logic::visual::theme::ThemeData);

