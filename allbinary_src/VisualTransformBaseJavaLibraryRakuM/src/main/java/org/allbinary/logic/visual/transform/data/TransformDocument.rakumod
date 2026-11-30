# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::data::TransformDocumentInterface;
my $jci_TransformDocument;

class org::allbinary::logic::visual::transform::data::TransformDocument is java::lang::Object does org::allbinary::logic::visual::transform::data::TransformDocumentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_baseNode is rw = Any;
    has $.jf_document is rw = Any;

    submethod TWEAK() { $jci_TransformDocument or org::allbinary::logic::visual::transform::data::TransformDocument.jclinit; }

    method jclinit() {
        return if $jci_TransformDocument;
        $jci_TransformDocument = True;
    }

    method initFields_TransformDocument() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TransformDocument_0() {
        self.jinit_Object_0();
        self.initFields_TransformDocument();
        {
            $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
            my $allbinaryNode = $!jf_document.createElement_1('allbinary');
            $!jf_baseNode = $allbinaryNode;
            $!jf_document.appendChild_1($!jf_baseNode);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.putF_3(self.log_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
            }
            CATCH { default {
                my $jcaughtN69243 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69243, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69243;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69243);
                }
            } }
        }
        self;
    }
    method getBaseNode_0() {
        return $!jf_baseNode;
    }
    method getDoc_0() {
        return $!jf_document;
    }
    method log_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if ((($!jf_baseNode).defined)) {
            $stringBuffer.append_1('BaseNode: ');
            $stringBuffer.append_1($!jf_baseNode.getNodeName_0());
        } else {
            $stringBuffer.append_1('Log-Error: BaseNode is Null');
        }
        $stringBuffer.append_1("\nDocument: ");
        $stringBuffer.append_1(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($!jf_document));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::visual::transform::data::TransformDocument', org::allbinary::logic::visual::transform::data::TransformDocument);

