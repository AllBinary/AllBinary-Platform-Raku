# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_SimpleTransform;

class org::allbinary::data::tree::dom::SimpleTransform is java::lang::Object {
    has $.jf_xsltFilePath is rw = Any;
    has $.jf_dataFilePath is rw = Any;

    submethod TWEAK() { $jci_SimpleTransform or org::allbinary::data::tree::dom::SimpleTransform.jclinit; }

    method jclinit() {
        return if $jci_SimpleTransform;
        $jci_SimpleTransform = True;
    }

    method initFields_SimpleTransform() {
        self;
    }
    method jinit_SimpleTransform_2($xsltFilePath is copy, $dataFilePath is copy) {
        self.jinit_Object_0();
        self.initFields_SimpleTransform();
        $!jf_xsltFilePath = $xsltFilePath;
        $!jf_dataFilePath = $dataFilePath;
        self;
    }
    method transform_0() {
        my $inputStream = JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1(JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($!jf_xsltFilePath));
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1(JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1(JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($!jf_dataFilePath)));
        my $result = JR.c('org::allbinary::data::tree::dom::XslHelper').getInstance_0().translate_2(JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1($inputStream), JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('java::io::StringBufferInputStream').new.jinit_StringBufferInputStream_1(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document))));
        return $result;
    }
}


JR.register('org::allbinary::data::tree::dom::SimpleTransform', org::allbinary::data::tree::dom::SimpleTransform);

