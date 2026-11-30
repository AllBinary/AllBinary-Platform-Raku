# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::HtmlTag;
my $jci_HtmlRow;

class org::allbinary::logic::visual::dhtml::html::table::HtmlRow is org::allbinary::logic::visual::dhtml::html::HtmlTag {
    has $.jf_END is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_ENDTAG is rw = Any;
    has $.jf_numberOfColumns is rw = 0;
    has $.jf_before is rw = Any;
    has $.jf_after is rw = Any;
    has $.jf_htmlCellsVector is rw = Any;

    submethod TWEAK() { $jci_HtmlRow or org::allbinary::logic::visual::dhtml::html::table::HtmlRow.jclinit; }

    method jclinit() {
        return if $jci_HtmlRow;
        $jci_HtmlRow = True;
        org::allbinary::logic::visual::dhtml::html::HtmlTag.jclinit;
    }

    method initFields_HtmlRow() {
        $!jf_END = '>';
        $!jf_START = '<tr ';
        $!jf_ENDTAG = '</tr>';
        $!jf_numberOfColumns = 0;
        self;
    }
    method jinit_HtmlRow_2($before is copy, $after is copy) {
        self.jinit_HtmlTag_0();
        self.initFields_HtmlRow();
        $!jf_before = JR.newString($before);
        $!jf_after = JR.newString($after);
        $!jf_htmlCellsVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method addCell_1($htmlCell is copy) {
        $!jf_htmlCellsVector.add_1($htmlCell);
        JR.inc('INT', $!jf_numberOfColumns, 1);
    }
    method getNumberOfColumns_0() {
        return $!jf_numberOfColumns;
    }
    method toString_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $attributeKeys = self.jf_otherAttributes.keySet_0().toArray_0();
        my $attributeSize = $attributeKeys.elems;
        my $cellSize = $!jf_htmlCellsVector.size_0();
        $result = $!jf_before;
        $result = (JR.str($result) ~ JR.s($!jf_START));
        $result = (JR.str($result) ~ JR.s(' '));
        {
            my $i = 0;
            loop (; ($i < $attributeSize); JR.inc('INT', $i, 1)) {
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
        {
            my $i = 0;
            loop (; ($i < $cellSize); JR.inc('INT', $i, 1)) {
            $result = (JR.str($result) ~ JR.s($!jf_htmlCellsVector.get_1($i).toString_0()));
            $result = (JR.str($result) ~ JR.s(' '));
        }
        }
        $result = (JR.str($result) ~ JR.s($!jf_ENDTAG));
        $result = (JR.str($result) ~ JR.s($!jf_after));
        return $result;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::table::HtmlRow', org::allbinary::logic::visual::dhtml::html::table::HtmlRow);

