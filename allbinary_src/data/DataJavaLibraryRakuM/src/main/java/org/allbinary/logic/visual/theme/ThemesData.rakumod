# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThemesData;
my $jsf_ThemesData__instance = Any;

class org::allbinary::logic::visual::theme::ThemesData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_ThemesData or org::allbinary::logic::visual::theme::ThemesData.jclinit; }

    method jclinit() {
        return if $jci_ThemesData;
        $jci_ThemesData = True;
        $jsf_ThemesData__instance = JR.c('org::allbinary::logic::visual::theme::ThemesData').new.jinit_ThemesData_0();
    }
    method jsget_instance() is rw { $jci_ThemesData or org::allbinary::logic::visual::theme::ThemesData.jclinit; $jsf_ThemesData__instance }

    method initFields_ThemesData() {
        $!jf_NAME = 'THEMES_NAME';
        self;
    }
    method getInstance_0() {
        $jci_ThemesData or org::allbinary::logic::visual::theme::ThemesData.jclinit;
        return $jsf_ThemesData__instance;
    }
    method jinit_ThemesData_0() {
        self.jinit_Object_0();
        self.initFields_ThemesData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::theme::ThemesData', org::allbinary::logic::visual::theme::ThemesData);

