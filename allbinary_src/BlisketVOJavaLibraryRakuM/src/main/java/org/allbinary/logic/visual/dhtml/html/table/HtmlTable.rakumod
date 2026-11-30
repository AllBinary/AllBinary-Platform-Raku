# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::HtmlTag;
my $jci_HtmlTable;

class org::allbinary::logic::visual::dhtml::html::table::HtmlTable is org::allbinary::logic::visual::dhtml::html::HtmlTag {
    has $.jf_END is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_ENDTAG is rw = Any;
    has $.jf_CLASS is rw = Any;
    has $.jf_DIRECTION is rw = Any;
    has $.jf_ID is rw = Any;
    has $.jf_LANG is rw = Any;
    has $.jf_UNITS is rw = Any;
    has $.jf_BORDER is rw = Any;
    has $.jf_CELLPADDING is rw = Any;
    has $.jf_CELLSPACING is rw = Any;
    has $.jf_COLS is rw = Any;
    has $.jf_FLOAT is rw = Any;
    has $.jf_FRAME is rw = Any;
    has $.jf_RULES is rw = Any;
    has $.jf_STYLE is rw = Any;
    has $.jf_BORDERCOLLAPSE is rw = Any;
    has $.jf_numberOfColumns is rw = 0;
    has $.jf_before is rw = Any;
    has $.jf_border is rw = Any;
    has $.jf_cellpadding is rw = Any;
    has $.jf_cellspacing is rw = Any;
    has $.jf_style is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_after is rw = Any;
    has $.jf_htmlRowsVector is rw = Any;

    submethod TWEAK() { $jci_HtmlTable or org::allbinary::logic::visual::dhtml::html::table::HtmlTable.jclinit; }

    method jclinit() {
        return if $jci_HtmlTable;
        $jci_HtmlTable = True;
        org::allbinary::logic::visual::dhtml::html::HtmlTag.jclinit;
    }

    method initFields_HtmlTable() {
        $!jf_END = '>';
        $!jf_START = '<table ';
        $!jf_ENDTAG = '</table>';
        $!jf_CLASS = 'class';
        $!jf_DIRECTION = 'dir';
        $!jf_ID = 'id';
        $!jf_LANG = 'lang';
        $!jf_UNITS = 'units';
        $!jf_BORDER = 'border';
        $!jf_CELLPADDING = 'cellpadding';
        $!jf_CELLSPACING = 'cellspacing';
        $!jf_COLS = 'cols';
        $!jf_FLOAT = 'float';
        $!jf_FRAME = 'frame';
        $!jf_RULES = 'rules';
        $!jf_STYLE = 'style';
        $!jf_BORDERCOLLAPSE = 'border-collapse: collapse';
        $!jf_numberOfColumns = 0;
        self;
    }
    method jinit_HtmlTable_4($before is copy, $cellpadding is copy, $cellspacing is copy, $after is copy) {
        self.jinit_HtmlTag_0();
        self.initFields_HtmlTable();
        $!jf_before = $before;
        $!jf_cellpadding = $cellpadding;
        $!jf_cellspacing = $cellspacing;
        $!jf_after = $after;
        $!jf_htmlRowsVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.addAttribute_2($!jf_BORDER, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        self.addAttribute_2($!jf_CELLPADDING, $!jf_cellpadding);
        self.addAttribute_2($!jf_CELLSPACING, $!jf_cellspacing);
        self.addAttribute_2($!jf_STYLE, $!jf_BORDERCOLLAPSE);
        self;
    }
    method addRow_1($htmlRow is copy) {
        if (($!jf_numberOfColumns < $htmlRow.getNumberOfColumns_0())) {
            $!jf_numberOfColumns = $htmlRow.getNumberOfColumns_0();
        }
        $!jf_htmlRowsVector.add_1($htmlRow);
    }
    method toString_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $attributeKeys = self.jf_otherAttributes.keySet_0().toArray_0();
        $result = $!jf_before;
        $result = (JR.str($result) ~ JR.s($!jf_START));
        $result = (JR.str($result) ~ JR.s(' '));
        {
            my $i = 0;
            loop (; ($i < $attributeKeys.elems); JR.inc('INT', $i, 1)) {
            my $key = $attributeKeys[$i];
            my $value = self.jf_otherAttributes.get_1($key);
            if (((($value).defined) && ($value.compareTo_1($stringUtil.jf_EMPTY_STRING) != 0))) {
                $result = (JR.str($result) ~ JR.s($key));
                $result = (JR.str($result) ~ JR.s("=\""));
                $result = (JR.str($result) ~ JR.s($value));
                $result = (JR.str($result) ~ JR.s("\" "));
            }
        }
        }
        $result = (JR.str($result) ~ JR.s($!jf_END));
        my $size = $!jf_htmlRowsVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            $result = (JR.str($result) ~ JR.s($!jf_htmlRowsVector.get_1($i).toString_0()));
            $result = (JR.str($result) ~ JR.s(' '));
        }
        }
        $result = (JR.str($result) ~ JR.s($!jf_ENDTAG));
        $result = (JR.str($result) ~ JR.s($!jf_after));
        return $result;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::table::HtmlTable', org::allbinary::logic::visual::dhtml::html::table::HtmlTable);

