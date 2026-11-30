# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogoData;
my $jsf_LogoData__instance = Any;

class org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_IMAGEPATH is rw = Any;
    has $.jf_IMAGEFILENAME is rw = Any;
    has $.jf_IMAGE is rw = Any;

    submethod TWEAK() { $jci_LogoData or org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData.jclinit; }

    method jclinit() {
        return if $jci_LogoData;
        $jci_LogoData = True;
        $jsf_LogoData__instance = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').new.jinit_LogoData_0();
    }
    method jsget_instance() is rw { $jci_LogoData or org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData.jclinit; $jsf_LogoData__instance }

    method initFields_LogoData() {
        $!jf_NAME = 'LOGO_NAME';
        $!jf_IMAGEPATH = 'LOGO_IMAGE_PATH';
        $!jf_IMAGEFILENAME = 'LOGO_IMAGE_FILE_NAME';
        $!jf_IMAGE = 'LOGO_IMAGE';
        self;
    }
    method getInstance_0() {
        $jci_LogoData or org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData.jclinit;
        return $jsf_LogoData__instance;
    }
    method jinit_LogoData_0() {
        self.jinit_Object_0();
        self.initFields_LogoData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData', org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData);

