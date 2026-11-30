# Generated Code Do Not Modify
# package org.allbinary.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommonLabels;
my $jsf_CommonLabels__instance = Any;

class org::allbinary::string::CommonLabels is java::lang::Object {
    has $.jf_WIDTH_LABEL is rw = Any;
    has $.jf_HEIGHT_LABEL is rw = Any;
    has $.jf_END_LABEL is rw = Any;
    has $.jf_TOTAL_LABEL is rw = Any;
    has $.jf_INDEX_LABEL is rw = Any;
    has $.jf_START_LABEL is rw = Any;
    has $.jf_COMMAND_LABEL is rw = Any;
    has $.jf_NAME_LABEL is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_ELAPSED is rw = Any;
    has $.jf_CURRENT is rw = Any;
    has $.jf_NEXT is rw = Any;
    has $.jf_ITEM_LABEL is rw = Any;
    has $.jf_RESULT_ is rw = Any;
    has $.jf_COLON_SEP is rw = Any;

    submethod TWEAK() { $jci_CommonLabels or org::allbinary::string::CommonLabels.jclinit; }

    method jclinit() {
        return if $jci_CommonLabels;
        $jci_CommonLabels = True;
        $jsf_CommonLabels__instance = JR.c('org::allbinary::string::CommonLabels').new.jinit_CommonLabels_0();
    }
    method jsget_instance() is rw { $jci_CommonLabels or org::allbinary::string::CommonLabels.jclinit; $jsf_CommonLabels__instance }

    method initFields_CommonLabels() {
        $!jf_WIDTH_LABEL = ' Width: ';
        $!jf_HEIGHT_LABEL = ' Height: ';
        $!jf_END_LABEL = 'End: ';
        $!jf_TOTAL_LABEL = 'Total: ';
        $!jf_INDEX_LABEL = 'index: ';
        $!jf_START_LABEL = 'Start: ';
        $!jf_COMMAND_LABEL = 'Command: ';
        $!jf_NAME_LABEL = 'Name: ';
        $!jf_START = $!jf_START_LABEL;
        $!jf_ELAPSED = ' Elapsed: ';
        $!jf_CURRENT = ' Current: ';
        $!jf_NEXT = 'Next';
        $!jf_ITEM_LABEL = 'Item: ';
        $!jf_RESULT_ = 'Result: ';
        $!jf_COLON_SEP = ': ';
        self;
    }

    method jinit_CommonLabels_0() {
        self.jinit_Object_0();
        self.initFields_CommonLabels();
        self;
    }
    method getInstance_0() {
        $jci_CommonLabels or org::allbinary::string::CommonLabels.jclinit;
        return $jsf_CommonLabels__instance;
    }
}


JR.register('org::allbinary::string::CommonLabels', org::allbinary::string::CommonLabels);

