# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::HtmlTag;
my $jci_HtmlInput;

class org::allbinary::logic::visual::dhtml::html::input::HtmlInput is org::allbinary::logic::visual::dhtml::html::HtmlTag {
    has $.jf_END is rw = Any;
    has $.jf_STARTINPUT is rw = Any;
    has $.jf_ENDINPUT is rw = Any;
    has $.jf_TYPE is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_before is rw = Any;
    has $.jf_type is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_after is rw = Any;

    submethod TWEAK() { $jci_HtmlInput or org::allbinary::logic::visual::dhtml::html::input::HtmlInput.jclinit; }

    method jclinit() {
        return if $jci_HtmlInput;
        $jci_HtmlInput = True;
        org::allbinary::logic::visual::dhtml::html::HtmlTag.jclinit;
    }

    method initFields_HtmlInput() {
        $!jf_END = '>';
        $!jf_STARTINPUT = '<INPUT ';
        $!jf_ENDINPUT = '</INPUT>';
        $!jf_TYPE = "TYPE=\"";
        $!jf_NAME = "NAME=\"";
        self;
    }
    method jinit_HtmlInput_4($before is copy, $type is copy, $name is copy, $after is copy) {
        self.jinit_HtmlTag_0();
        self.initFields_HtmlInput();
        $!jf_before = $before;
        $!jf_type = $type;
        $!jf_name = $name;
        $!jf_after = $after;
        self;
    }
    method toString_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $attributeKeys = self.jf_otherAttributes.keySet_0().toArray_0();
        my $attributeSize = $attributeKeys.elems;
        $result = $!jf_before;
        $result = (JR.str($result) ~ JR.s($!jf_STARTINPUT));
        $result = (JR.str($result) ~ JR.s($!jf_TYPE));
        $result = (JR.str($result) ~ JR.s($!jf_type));
        $result = (JR.str($result) ~ JR.s("\" "));
        $result = (JR.str($result) ~ JR.s($!jf_NAME));
        $result = (JR.str($result) ~ JR.s($!jf_name));
        $result = (JR.str($result) ~ JR.s("\" "));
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
        $result = (JR.str($result) ~ JR.s($!jf_ENDINPUT));
        $result = (JR.str($result) ~ JR.s($!jf_after));
        return $result;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::input::HtmlInput', org::allbinary::logic::visual::dhtml::html::input::HtmlInput);

