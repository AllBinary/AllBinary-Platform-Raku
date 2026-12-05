# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomDocumentFileHelper;

class org::allbinary::data::tree::dom::document::DomDocumentFileHelper is java::lang::Object {

    submethod TWEAK() { $jci_DomDocumentFileHelper or org::allbinary::data::tree::dom::document::DomDocumentFileHelper.jclinit; }

    method jclinit() {
        return if $jci_DomDocumentFileHelper;
        $jci_DomDocumentFileHelper = True;
    }

    method initFields_DomDocumentFileHelper() {
        self;
    }
    method jinit_DomDocumentFileHelper_0() {
        self.jinit_Object_0();
        self.initFields_DomDocumentFileHelper();
        self;
    }
    method createDocument_1($xmlFile is copy) {
        $jci_DomDocumentFileHelper or org::allbinary::data::tree::dom::document::DomDocumentFileHelper.jclinit;
        {
            return JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1(JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($xmlFile));
            CATCH { default {
                my $jcaughtN69965 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69965, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69965;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69965);
                }
            } }
        }
    }
    method save_2($file is copy, $document is copy) {
        $jci_DomDocumentFileHelper or org::allbinary::data::tree::dom::document::DomDocumentFileHelper.jclinit;
        my $dataOutputStream = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);; Nil; }
            my $copyTransformerFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
            my $copyTransformer = $copyTransformerFactory.newTransformer_0();
            my $domSource = JR.c('javax::xml::transform::dom::DOMSource').new.jinit_DOMSource_1($document);
            if ($file.isFile_0()) {
                $file.delete_0();
            }
            $file.createNewFile_0();
            $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($file);
            my $streamResult = JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($dataOutputStream);
            $copyTransformer.transform_2($domSource, $streamResult);
            $dataOutputStream.flush_0();
            CATCH { default {
                my $jcaughtN70172 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70172, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70172;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70172);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::document::DomDocumentFileHelper', org::allbinary::data::tree::dom::document::DomDocumentFileHelper);

