# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
use v6.d;
need JR;
need java::lang::Object;
my $jci_TitleData;
my $jsf_TitleData__instance = Any;

class org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_TEXT is rw = Any;
    has $.jf_VIEWNAMEKEY is rw = Any;
    has $.jf_MAXLEN is rw = 0;

    submethod TWEAK() { $jci_TitleData or org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData.jclinit; }

    method jclinit() {
        return if $jci_TitleData;
        $jci_TitleData = True;
        $jsf_TitleData__instance = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').new.jinit_TitleData_0();
    }
    method jsget_instance() is rw { $jci_TitleData or org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData.jclinit; $jsf_TitleData__instance }

    method initFields_TitleData() {
        $!jf_NAME = 'TITLE_NAME';
        $!jf_TEXT = 'TITLE_TEXT';
        $!jf_VIEWNAMEKEY = 'Title';
        $!jf_MAXLEN = 255;
        self;
    }
    method getInstance_0() {
        $jci_TitleData or org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData.jclinit;
        return $jsf_TitleData__instance;
    }
    method jinit_TitleData_0() {
        self.jinit_Object_0();
        self.initFields_TitleData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData', org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData);

