# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_XslHelper;
my $jsf_XslHelper__instance = Any;

class org::allbinary::data::tree::dom::XslHelper is java::lang::Object {

    submethod TWEAK() { $jci_XslHelper or org::allbinary::data::tree::dom::XslHelper.jclinit; }

    method jclinit() {
        return if $jci_XslHelper;
        $jci_XslHelper = True;
        $jsf_XslHelper__instance = JR.c('org::allbinary::data::tree::dom::XslHelper').new.jinit_XslHelper_0();
    }
    method jsget_instance() is rw { $jci_XslHelper or org::allbinary::data::tree::dom::XslHelper.jclinit; $jsf_XslHelper__instance }

    method initFields_XslHelper() {
        self;
    }
    method getInstance_0() {
        $jci_XslHelper or org::allbinary::data::tree::dom::XslHelper.jclinit;
        return $jsf_XslHelper__instance;
    }
    method jinit_XslHelper_0() {
        self.jinit_Object_0();
        self.initFields_XslHelper();
        self;
    }
    multi method translate_3($xsltStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }, $xmlStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }, $streamResult is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamResult')) }) {
        {
            my $transformerFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
            my $transformer = $transformerFactory.newTransformer_1($xsltStreamSource);
            $transformer.transform_2($xmlStreamSource, $streamResult);
            return $streamResult.getOutputStream_0();
            CATCH { default {
                my $jcaughtN67900 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67900, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67900;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN67900);
                }
            } }
        }
    }
    method translate_4($resolver is copy, $xsltStreamSource is copy, $xmlStreamSource is copy, $streamResult is copy) {
        {
            my $tFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
            $tFactory.setURIResolver_1($resolver);
            my $transformer = $tFactory.newTransformer_1($xsltStreamSource);
            $transformer.transform_2($xmlStreamSource, $streamResult);
            return $streamResult.getOutputStream_0();
            CATCH { default {
                my $jcaughtN68253 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68253, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68253;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68253);
                }
            } }
        }
    }
    method translateTemplate_2($templates is copy, $xmlStreamSource is copy) {
        {
            my $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $streamResult = JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($outputStream);
            $templates.newTransformer_0().transform_2($xmlStreamSource, $streamResult);
            return $streamResult.getOutputStream_0().toString_0();
            CATCH { default {
                my $jcaughtN68665 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68665, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68665;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68665);
                }
            } }
        }
    }
    multi method translate_2($xsltStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }, $xmlDocument is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        {
            my $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            return self.translate_3($xsltStreamSource, JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('java::io::StringBufferInputStream').new.jinit_StringBufferInputStream_1(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($xmlDocument))), JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($outputStream)).toString_0();
            CATCH { default {
                my $jcaughtN68989 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68989, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68989;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68989);
                }
            } }
        }
    }
    multi method translate_2($xsltStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }, $xmlStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }) {
        {
            my $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            return self.translate_3($xsltStreamSource, $xmlStreamSource, JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($outputStream)).toString_0();
            CATCH { default {
                my $jcaughtN69295 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69295, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69295;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69295);
                }
            } }
        }
    }
    multi method translate_3($resolver is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::URIResolver')) }, $xsltStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }, $xmlStreamSource is copy where { !.defined || JR.instanceOf($_, JR.c('javax::xml::transform::stream::StreamSource')) }) {
        {
            my $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            return self.translate_4($resolver, $xsltStreamSource, $xmlStreamSource, JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($outputStream)).toString_0();
            CATCH { default {
                my $jcaughtN69552 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69552, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69552;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69552);
                }
            } }
        }
    }
    method export_3($outputFile is copy, $xsltFilePath is copy, $xmlDocument is copy) {
        {
            $outputFile.createNewFile_0();
            self.translate_3(JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1($xsltFilePath), JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('java::io::StringBufferInputStream').new.jinit_StringBufferInputStream_1(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($xmlDocument))), JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($outputFile));
            CATCH { default {
                my $jcaughtN69841 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69841, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69841;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69841);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::XslHelper', org::allbinary::data::tree::dom::XslHelper);

