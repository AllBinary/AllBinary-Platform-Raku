# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbXslHelper;
my $jsf_AbXslHelper__instance = Any;

class org::allbinary::data::tree::dom::AbXslHelper is java::lang::Object {

    submethod TWEAK() { $jci_AbXslHelper or org::allbinary::data::tree::dom::AbXslHelper.jclinit; }

    method jclinit() {
        return if $jci_AbXslHelper;
        $jci_AbXslHelper = True;
        $jsf_AbXslHelper__instance = JR.c('org::allbinary::data::tree::dom::AbXslHelper').new.jinit_AbXslHelper_0();
    }
    method jsget_instance() is rw { $jci_AbXslHelper or org::allbinary::data::tree::dom::AbXslHelper.jclinit; $jsf_AbXslHelper__instance }

    method initFields_AbXslHelper() {
        self;
    }

    method jinit_AbXslHelper_0() {
        self.jinit_Object_0();
        self.initFields_AbXslHelper();
        self;
    }
    method getInstance_0() {
        $jci_AbXslHelper or org::allbinary::data::tree::dom::AbXslHelper.jclinit;
        return $jsf_AbXslHelper__instance;
    }
    multi method translate_2($xslFile is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, $xmlFile is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return self.translate_2($xslFile.getAbsolutePath_0(), $xmlFile.getAbsolutePath_0());
    }
    multi method translate_2($xslPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }, $xmlPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        return self.translate_2($xslPath.getPath_0(), $xmlPath.getPath_0());
    }
    multi method translate_2($xsltFilePath is copy where { !.defined || $_ ~~ Str }, $xmlFilePath is copy where { !.defined || $_ ~~ Str }) {
        {
            my $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            return JR.c('org::allbinary::data::tree::dom::XslHelper').getInstance_0().translate_3(JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1($xsltFilePath), JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1($xmlFilePath), JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($outputStream)).toString_0();
            CATCH { default {
                my $jcaughtN68361 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68361, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68361;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68361);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::AbXslHelper', org::allbinary::data::tree::dom::AbXslHelper);

