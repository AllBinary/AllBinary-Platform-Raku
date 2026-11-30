# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ColorsView;

class org::allbinary::logic::visual::dhtml::style::color::ColorsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_commonPhoneStrings is rw = Any;
    has $.jf_HEXRADIX is rw = 0;
    has $.jf_MAX is rw = 0;
    has $.jf_delta is rw = 0;

    submethod TWEAK() { $jci_ColorsView or org::allbinary::logic::visual::dhtml::style::color::ColorsView.jclinit; }

    method jclinit() {
        return if $jci_ColorsView;
        $jci_ColorsView = True;
    }

    method initFields_ColorsView() {
        $!jf_commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        $!jf_HEXRADIX = 16;
        $!jf_MAX = 255;
        $!jf_delta = 20;
        self;
    }
    method jinit_ColorsView_0() {
        self.jinit_Object_0();
        self.initFields_ColorsView();
        self;
    }
    method getColorNode_4($document is copy, $redIndex is copy, $greenIndex is copy, $blueIndex is copy) {
        my $hexColorStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (($redIndex < $!jf_HEXRADIX)) {
            $hexColorStringBuffer.append_1($!jf_commonPhoneStrings.jf_ZERO);
        }
        $hexColorStringBuffer.append_1(JR.c('java::lang::Integer').toString_2($redIndex, $!jf_HEXRADIX));
        if (($greenIndex < $!jf_HEXRADIX)) {
            $hexColorStringBuffer.append_1($!jf_commonPhoneStrings.jf_ZERO);
        }
        $hexColorStringBuffer.append_1(JR.c('java::lang::Integer').toString_2($greenIndex, $!jf_HEXRADIX));
        if (($blueIndex < $!jf_HEXRADIX)) {
            $hexColorStringBuffer.append_1($!jf_commonPhoneStrings.jf_ZERO);
        }
        $hexColorStringBuffer.append_1(JR.c('java::lang::Integer').toString_2($blueIndex, $!jf_HEXRADIX));
        my $colorNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorData').getInstance_0().jf_NAME, $hexColorStringBuffer.toString_0());
        return $colorNode;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorsData').getInstance_0().jf_NAME, 'RGB Colors In Hex');
        my $blackNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorData').getInstance_0().jf_NAME, '000000');
        $node.appendChild_1($blackNode);
        {
            my $index = 0;
            loop (; ($index < $!jf_MAX); $index = JR.i32($index + $!jf_delta)) {
            my $hexColorStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (($index < $!jf_HEXRADIX)) {
                $hexColorStringBuffer.append_1($!jf_commonPhoneStrings.jf_ZERO);
            }
            $hexColorStringBuffer.append_1(JR.c('java::lang::Integer').toString_2($index, $!jf_HEXRADIX));
            if (($index < $!jf_HEXRADIX)) {
                $hexColorStringBuffer.append_1($!jf_commonPhoneStrings.jf_ZERO);
            }
            $hexColorStringBuffer.append_1(JR.c('java::lang::Integer').toString_2($index, $!jf_HEXRADIX));
            if (($index < $!jf_HEXRADIX)) {
                $hexColorStringBuffer.append_1($!jf_commonPhoneStrings.jf_ZERO);
            }
            $hexColorStringBuffer.append_1(JR.c('java::lang::Integer').toString_2($index, $!jf_HEXRADIX));
            my $colorNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorData').getInstance_0().jf_NAME, $hexColorStringBuffer.toString_0());
            $node.appendChild_1($colorNode);
        }
        }
        my $whiteNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorData').getInstance_0().jf_NAME, 'FFFFFF');
        $node.appendChild_1($whiteNode);
        {
            my $blueIndex = JR.idiv($!jf_MAX, 2);
            loop (; ($blueIndex < $!jf_MAX); $blueIndex = JR.i32($blueIndex + $!jf_delta)) {
            {
                my $greenIndex = 0;
                loop (; ($greenIndex < JR.idiv($!jf_MAX, 2)); $greenIndex = JR.i32($greenIndex + $!jf_delta)) {
                {
                    my $redIndex = 0;
                    loop (; ($redIndex < JR.idiv($!jf_MAX, 2)); $redIndex = JR.i32($redIndex + $!jf_delta)) {
                    $node.appendChild_1(self.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex));
                }
                }
            }
            }
        }
        }
        {
            my $redIndex = JR.idiv($!jf_MAX, 2);
            loop (; ($redIndex < $!jf_MAX); $redIndex = JR.i32($redIndex + $!jf_delta)) {
            {
                my $greenIndex = 0;
                loop (; ($greenIndex < JR.idiv($!jf_MAX, 2)); $greenIndex = JR.i32($greenIndex + $!jf_delta)) {
                {
                    my $blueIndex = 0;
                    loop (; ($blueIndex < JR.idiv($!jf_MAX, 2)); $blueIndex = JR.i32($blueIndex + $!jf_delta)) {
                    $node.appendChild_1(self.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex));
                }
                }
            }
            }
        }
        }
        {
            my $greenIndex = JR.idiv($!jf_MAX, 2);
            loop (; ($greenIndex < $!jf_MAX); $greenIndex = JR.i32($greenIndex + $!jf_delta)) {
            {
                my $redIndex = 0;
                loop (; ($redIndex < JR.idiv($!jf_MAX, 2)); $redIndex = JR.i32($redIndex + $!jf_delta)) {
                {
                    my $blueIndex = 0;
                    loop (; ($blueIndex < JR.idiv($!jf_MAX, 2)); $blueIndex = JR.i32($blueIndex + $!jf_delta)) {
                    $node.appendChild_1(self.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex));
                }
                }
            }
            }
        }
        }
        {
            my $greenIndex = 0;
            loop (; ($greenIndex < $!jf_MAX); $greenIndex = JR.i32($greenIndex + JR.i32(2 * $!jf_delta))) {
            {
                my $redIndex = 0;
                loop (; ($redIndex < $!jf_MAX); $redIndex = JR.i32($redIndex + JR.i32(2 * $!jf_delta))) {
                {
                    my $blueIndex = 0;
                    loop (; ($blueIndex < $!jf_MAX); $blueIndex = JR.i32($blueIndex + JR.i32(2 * $!jf_delta))) {
                    $node.appendChild_1(self.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex));
                }
                }
            }
            }
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::color::ColorsView', org::allbinary::logic::visual::dhtml::style::color::ColorsView);

