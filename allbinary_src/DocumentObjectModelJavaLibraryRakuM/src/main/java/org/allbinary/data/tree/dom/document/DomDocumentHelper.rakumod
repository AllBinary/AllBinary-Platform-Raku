# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomDocumentHelper;

class org::allbinary::data::tree::dom::document::DomDocumentHelper is java::lang::Object {

    submethod TWEAK() { $jci_DomDocumentHelper or org::allbinary::data::tree::dom::document::DomDocumentHelper.jclinit; }

    method jclinit() {
        return if $jci_DomDocumentHelper;
        $jci_DomDocumentHelper = True;
    }

    method initFields_DomDocumentHelper() {
        self;
    }
    method jinit_DomDocumentHelper_0() {
        self.jinit_Object_0();
        self.initFields_DomDocumentHelper();
        self;
    }
    method init_0() {
        $jci_DomDocumentHelper or org::allbinary::data::tree::dom::document::DomDocumentHelper.jclinit;
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        JR.c('java::lang::System').setProperty_2('jdk.xml.maxElementDepth', $commonPhoneStrings.jf_ZERO);
        JR.c('java::lang::System').setProperty_2('jdk.xml.xpathExprOpLimit', $commonPhoneStrings.jf_ZERO);
        JR.c('java::lang::System').setProperty_2('jdk.xml.xpathTotalOpLimit', $commonPhoneStrings.jf_ZERO);
        my $LIMIT = '500000';
        JR.c('java::lang::System').setProperty_2('jdk.xml.maxGeneralEntitySizeLimit', $LIMIT);
        JR.c('java::lang::System').setProperty_2('jdk.xml.totalEntitySizeLimit', $LIMIT);
    }
    method create_0() {
        $jci_DomDocumentHelper or org::allbinary::data::tree::dom::document::DomDocumentHelper.jclinit;
        {
            my $factory = JR.c('javax::xml::parsers::DocumentBuilderFactory').newInstance_0();
            my $builder = $factory.newDocumentBuilder_0();
            my $document = $builder.newDocument_0();
            return $document;
            CATCH { default {
                my $jcaughtN68834 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68834, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68834;
            return Any;
                } else {
                    JR.throw($jcaughtN68834);
                }
            } }
        }
    }
    multi method create_1($inputStream is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::InputStream')) }) {
        $jci_DomDocumentHelper or org::allbinary::data::tree::dom::document::DomDocumentHelper.jclinit;
        {
            my $factory = JR.c('javax::xml::parsers::DocumentBuilderFactory').newInstance_0();
            my $builder = $factory.newDocumentBuilder_0();
            my $document = $builder.parse_1($inputStream);
            return $document;
            CATCH { default {
                my $jcaughtN69058 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69058, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69058;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69058);
                }
            } }
        }
    }
    multi method create_1($xmlString is copy where { !.defined || $_ ~~ Str }) {
        $jci_DomDocumentHelper or org::allbinary::data::tree::dom::document::DomDocumentHelper.jclinit;
        {
            my $factory = JR.c('javax::xml::parsers::DocumentBuilderFactory').newInstance_0();
            my $builder = $factory.newDocumentBuilder_0();
            my $document = $builder.parse_1(JR.c('java::io::StringBufferInputStream').new.jinit_StringBufferInputStream_1($xmlString));
            return $document;
            CATCH { default {
                my $jcaughtN69333 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69333, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69333;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69333);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::document::DomDocumentHelper', org::allbinary::data::tree::dom::document::DomDocumentHelper);

