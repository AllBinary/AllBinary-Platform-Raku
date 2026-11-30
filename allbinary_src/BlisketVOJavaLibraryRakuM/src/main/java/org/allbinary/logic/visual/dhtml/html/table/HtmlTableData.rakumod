# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlTableData;
my $jsf_HtmlTableData__instance = Any;

class org::allbinary::logic::visual::dhtml::html::table::HtmlTableData is java::lang::Object {
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_TOP is rw = Any;
    has $.jf_BOTTOM is rw = Any;
    has $.jf_TOPBOT is rw = Any;
    has $.jf_SIDES is rw = Any;
    has $.jf_ALL is rw = Any;
    has $.jf_BORDERED is rw = Any;
    has $.jf_BASIC is rw = Any;
    has $.jf_ROWS is rw = Any;
    has $.jf_FRAMES is rw = Any;

    submethod TWEAK() { $jci_HtmlTableData or org::allbinary::logic::visual::dhtml::html::table::HtmlTableData.jclinit; }

    method jclinit() {
        return if $jci_HtmlTableData;
        $jci_HtmlTableData = True;
        $jsf_HtmlTableData__instance = JR.c('org::allbinary::logic::visual::dhtml::html::table::HtmlTableData').new.jinit_HtmlTableData_0();
    }
    method jsget_instance() is rw { $jci_HtmlTableData or org::allbinary::logic::visual::dhtml::html::table::HtmlTableData.jclinit; $jsf_HtmlTableData__instance }

    method initFields_HtmlTableData() {
        $!jf_LEFT = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_LEFT;
        $!jf_RIGHT = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_RIGHT;
        $!jf_NONE = 'none';
        $!jf_TOP = 'top';
        $!jf_BOTTOM = 'bottom';
        $!jf_TOPBOT = 'topbot';
        $!jf_SIDES = 'sides';
        $!jf_ALL = 'all';
        $!jf_BORDERED = 'border';
        $!jf_BASIC = 'basic';
        $!jf_ROWS = 'rows';
        $!jf_FRAMES = [$!jf_NONE, $!jf_TOP, $!jf_BOTTOM, $!jf_TOPBOT, $!jf_SIDES, $!jf_ALL, $!jf_BORDERED,];
        self;
    }

    method jinit_HtmlTableData_0() {
        self.jinit_Object_0();
        self.initFields_HtmlTableData();
        self;
    }
    method getInstance_0() {
        $jci_HtmlTableData or org::allbinary::logic::visual::dhtml::html::table::HtmlTableData.jclinit;
        return $jsf_HtmlTableData__instance;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::table::HtmlTableData', org::allbinary::logic::visual::dhtml::html::table::HtmlTableData);

