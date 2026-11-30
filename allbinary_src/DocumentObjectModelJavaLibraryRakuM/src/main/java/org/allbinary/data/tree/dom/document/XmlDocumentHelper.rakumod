# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
use v6.d;
need JR;
need java::lang::Object;
my $jci_XmlDocumentHelper;
my $jsf_XmlDocumentHelper__instance = Any;

class org::allbinary::data::tree::dom::document::XmlDocumentHelper is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_INDENT_NUMBER is rw = Any;
    has $.jf_indent is rw = 0;
    has $.jf_ignoreDeclaration is rw = False;

    submethod TWEAK() { $jci_XmlDocumentHelper or org::allbinary::data::tree::dom::document::XmlDocumentHelper.jclinit; }

    method jclinit() {
        return if $jci_XmlDocumentHelper;
        $jci_XmlDocumentHelper = True;
        $jsf_XmlDocumentHelper__instance = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').new.jinit_XmlDocumentHelper_0();
    }
    method jsget_instance() is rw { $jci_XmlDocumentHelper or org::allbinary::data::tree::dom::document::XmlDocumentHelper.jclinit; $jsf_XmlDocumentHelper__instance }

    method initFields_XmlDocumentHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_INDENT_NUMBER = 'indent-number';
        self;
    }
    method getInstance_0() {
        $jci_XmlDocumentHelper or org::allbinary::data::tree::dom::document::XmlDocumentHelper.jclinit;
        return $jsf_XmlDocumentHelper__instance;
    }
    method jinit_XmlDocumentHelper_0() {
        self.jinit_Object_0();
        self.initFields_XmlDocumentHelper();
        self.init_2(4, True);
        self;
    }
    method init_2($indent is copy, $ignoreDeclaration is copy) {
        $!jf_indent = $indent;
        $!jf_ignoreDeclaration = $ignoreDeclaration;
    }
    method createTransformer_2($indent is copy, $ignoreDeclaration is copy) {
        my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        my $transformerFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
        $transformerFactory.setAttribute_2($!jf_INDENT_NUMBER, $indent);
        my $transformer = $transformerFactory.newTransformer_0();
        $transformer.setOutputProperty_2(JR.c('javax::xml::transform::OutputKeys').jsget_ENCODING, JR.c('org::allbinary::logic::java::characters::CharacterSetData').getInstance_0().jf_UTF_8);
        $transformer.setOutputProperty_2(JR.c('javax::xml::transform::OutputKeys').jsget_OMIT_XML_DECLARATION, ($ignoreDeclaration ?? $booleanFactory.jf_YES !! $booleanFactory.jf_NO));
        $transformer.setOutputProperty_2(JR.c('javax::xml::transform::OutputKeys').jsget_INDENT, $booleanFactory.jf_YES);
        return $transformer;
    }
    method createTransformer_0() {
        my $currentIndent = 0;
        my $currentIgnoreDeclaration = False;
        {;
            $currentIndent = $!jf_indent;
            $currentIgnoreDeclaration = $!jf_ignoreDeclaration;
        }
        return self.createTransformer_2($currentIndent, $currentIgnoreDeclaration);
    }
    method format_1($xmlString is copy) {
        return self.formatWithTransformer_2($xmlString, self.createTransformer_0());
    }
    method formatWithTransformer_2($xmlString is copy, $transformer is copy) {
        my $src = JR.c('org::xml::sax::InputSource').new.jinit_InputSource_1(JR.c('java::io::StringReader').new.jinit_StringReader_1($xmlString));
        my $document = JR.c('javax::xml::parsers::DocumentBuilderFactory').newInstance_0().newDocumentBuilder_0().parse_1($src);
        my $out = JR.c('java::io::StringWriter').new.jinit_StringWriter_0();
        $transformer.transform_2(JR.c('javax::xml::transform::dom::DOMSource').new.jinit_DOMSource_1($document), JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($out));
        return $out.toString_0();
    }
    method toString_1($document is copy) {
        $jci_XmlDocumentHelper or org::allbinary::data::tree::dom::document::XmlDocumentHelper.jclinit;
        {
            my $domSource = JR.c('javax::xml::transform::dom::DOMSource').new.jinit_DOMSource_1($document);
            my $byteArrayOutputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $streamResult = JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($byteArrayOutputStream);
            my $copyTransformerFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
            my $copyTransformer = $copyTransformerFactory.newTransformer_0();
            $copyTransformer.transform_2($domSource, $streamResult);
            return $byteArrayOutputStream.toString_0();
            CATCH { default {
                my $jcaughtN70075 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70075, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70075;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70075);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::document::XmlDocumentHelper', org::allbinary::data::tree::dom::document::XmlDocumentHelper);

