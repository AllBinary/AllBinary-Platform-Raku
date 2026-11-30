# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::HtmlTag;
my $jci_HtmlCell;

class org::allbinary::logic::visual::dhtml::html::table::HtmlCell is org::allbinary::logic::visual::dhtml::html::HtmlTag {
    has $.jf_END is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_ENDTAG is rw = Any;
    has $.jf_HEIGHT is rw = Any;
    has $.jf_WIDTH is rw = Any;
    has $.jf_height is rw = Any;
    has $.jf_width is rw = Any;
    has $.jf_before is rw = Any;
    has $.jf_body is rw = Any;
    has $.jf_after is rw = Any;

    submethod TWEAK() { $jci_HtmlCell or org::allbinary::logic::visual::dhtml::html::table::HtmlCell.jclinit; }

    method jclinit() {
        return if $jci_HtmlCell;
        $jci_HtmlCell = True;
        org::allbinary::logic::visual::dhtml::html::HtmlTag.jclinit;
    }

    method initFields_HtmlCell() {
        $!jf_END = '>';
        $!jf_START = '<td ';
        $!jf_ENDTAG = '</td>';
        $!jf_HEIGHT = 'height';
        $!jf_WIDTH = 'width';
        self;
    }
    method jinit_HtmlCell_4($before is copy, $width is copy, $height is copy, $after is copy) {
        self.jinit_HtmlTag_0();
        self.initFields_HtmlCell();
        $!jf_before = JR.newString($before);
        $!jf_after = JR.newString($after);
        $!jf_height = JR.newString($height);
        $!jf_width = JR.newString($width);
        self.addAttribute_2($!jf_HEIGHT, $!jf_height);
        self.addAttribute_2($!jf_WIDTH, $!jf_width);
        self;
    }
    method addText_1($body is copy) {
        $!jf_body = $body;
    }
    method toString_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $attributeKeys = self.jf_otherAttributes.keySet_0().toArray_0();
        my $attributeSize = $attributeKeys.elems;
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
        $result = (JR.str($result) ~ JR.s($!jf_body));
        $result = (JR.str($result) ~ JR.s($!jf_ENDTAG));
        $result = (JR.str($result) ~ JR.s($!jf_after));
        return $result;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::table::HtmlCell', org::allbinary::logic::visual::dhtml::html::table::HtmlCell);

