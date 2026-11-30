# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.select
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::HtmlTag;
my $jci_HtmlSelect;

class org::allbinary::logic::visual::dhtml::html::select::HtmlSelect is org::allbinary::logic::visual::dhtml::html::HtmlTag {
    has $.jf_END is rw = Any;
    has $.jf_STARTSELECT is rw = Any;
    has $.jf_ENDSELECT is rw = Any;
    has $.jf_SIZE is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_STARTOPTION is rw = Any;
    has $.jf_SELETED is rw = Any;
    has $.jf_ENDOPTION is rw = Any;
    has $.jf_before is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_after is rw = Any;
    has $.jf_size is rw = Any;
    has $.jf_selected is rw = Any;
    has $.jf_options is rw = Any;
    has $.jf_multiple is rw = Any;
    has $.jf_isMultipleSelect is rw = False;

    submethod TWEAK() { $jci_HtmlSelect or org::allbinary::logic::visual::dhtml::html::select::HtmlSelect.jclinit; }

    method jclinit() {
        return if $jci_HtmlSelect;
        $jci_HtmlSelect = True;
        org::allbinary::logic::visual::dhtml::html::HtmlTag.jclinit;
    }

    method initFields_HtmlSelect() {
        $!jf_END = '>';
        $!jf_STARTSELECT = '<SELECT ';
        $!jf_ENDSELECT = '</SELECT>';
        $!jf_SIZE = "SIZE=\"";
        $!jf_NAME = "NAME=\"";
        $!jf_STARTOPTION = '<OPTION';
        $!jf_SELETED = 'SELECTED';
        $!jf_ENDOPTION = '</OPTION>';
        $!jf_multiple = 'multiple';
        $!jf_isMultipleSelect = False;
        self;
    }
    method jinit_HtmlSelect_4($before is copy, $size is copy, $name is copy, $after is copy) {
        self.jinit_HtmlTag_0();
        self.initFields_HtmlSelect();
        $!jf_before = $before;
        $!jf_size = $size;
        $!jf_name = $name;
        $!jf_after = $after;
        $!jf_options = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method addOption_1($key is copy) {
        $!jf_options.add_1($key);
    }
    method addOptions_1($fileName is copy) {
        {
            my $lineReader = JR.c('org::allbinary::logic::io::LineReader').new.jinit_LineReader_1($fileName);
            while ($lineReader.hasNext_0()) {
                my $option = $lineReader.next_0();
                self.addOption_1($option);
            }
            CATCH { default {
                my $jcaughtN69729 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69729, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69729;
            self.addOption_1('Error');
                } else {
                    JR.throw($jcaughtN69729);
                }
            } }
        }
    }
    method setSelected_1($selected is copy) {
        $!jf_selected = $selected;
    }
    method isMultiple_0() {
        return $!jf_isMultipleSelect;
    }
    method setMultiple_1($value is copy) {
        $!jf_isMultipleSelect = $value;
    }
    method getOptions_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $optionsArray = $!jf_options.toArray_0();
        my $optionsSize = $optionsArray.elems;
        {
            my $i = 0;
            loop (; ($i < $optionsSize); JR.inc('INT', $i, 1)) {
            my $value = $optionsArray[$i];
            if (((($value).defined) && ($value.compareTo_1($stringUtil.jf_EMPTY_STRING) != 0))) {
                $result = (JR.str($result) ~ JR.s($!jf_STARTOPTION));
                $result = (JR.str($result) ~ JR.s($!jf_END));
                $result = (JR.str($result) ~ JR.s($value));
                $result = (JR.str($result) ~ JR.s($!jf_ENDOPTION));
            }
        }
        }
        return $result;
    }
    method toString_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $result = $stringUtil.jf_EMPTY_STRING;
        my $attributeKeys = self.jf_otherAttributes.keySet_0().toArray_0();
        my $attributeSize = $attributeKeys.elems;
        $result = $!jf_before;
        $result = (JR.str($result) ~ JR.s($!jf_STARTSELECT));
        $result = (JR.str($result) ~ JR.s($!jf_NAME));
        $result = (JR.str($result) ~ JR.s($!jf_name));
        $result = (JR.str($result) ~ JR.s("\" "));
        $result = (JR.str($result) ~ JR.s($!jf_SIZE));
        $result = (JR.str($result) ~ JR.s($!jf_size));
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
        if (self.isMultiple_0()) {
            $result = (JR.str($result) ~ JR.s((JR.s((JR.s(' ') ~ JR.s($!jf_multiple))) ~ JR.s(' '))));
        }
        $result = (JR.str($result) ~ JR.s($!jf_END));
        $result = (JR.str($result) ~ JR.str(self.getOptions_0()));
        $result = (JR.str($result) ~ JR.s($!jf_ENDSELECT));
        $result = (JR.str($result) ~ JR.s($!jf_after));
        return $result;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::select::HtmlSelect', org::allbinary::logic::visual::dhtml::html::select::HtmlSelect);

