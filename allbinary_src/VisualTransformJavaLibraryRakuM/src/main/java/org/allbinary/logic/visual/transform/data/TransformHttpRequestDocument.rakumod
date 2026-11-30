# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::data::TransformDocumentInterface;
my $jci_TransformHttpRequestDocument;
my $jsf_TransformHttpRequestDocument__language = 'en';
my $jsf_TransformHttpRequestDocument__local = 'US';

class org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument is java::lang::Object does org::allbinary::logic::visual::transform::data::TransformDocumentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_baseNode is rw = Any;
    has $.jf_document is rw = Any;

    submethod TWEAK() { $jci_TransformHttpRequestDocument or org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument.jclinit; }

    method jclinit() {
        return if $jci_TransformHttpRequestDocument;
        $jci_TransformHttpRequestDocument = True;
    }
    method jsget_language() is rw { $jci_TransformHttpRequestDocument or org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument.jclinit; $jsf_TransformHttpRequestDocument__language }
    method jsget_local() is rw { $jci_TransformHttpRequestDocument or org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument.jclinit; $jsf_TransformHttpRequestDocument__local }

    method initFields_TransformHttpRequestDocument() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TransformHttpRequestDocument_2($pageContext is copy, $weblisketSession is copy) {
        self.jinit_Object_0();
        self.initFields_TransformHttpRequestDocument();
        {
            my $contentType = JR.c('org::allbinary::logic::communication::http::AcceptableResponseGenerator').getInstance_0().get_1($pageContext.getRequest_0());
            $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
            my $contentTypeNode = $!jf_document.createElement_1($contentType);
            my $languageTypeNode = $!jf_document.createElement_1($jsf_TransformHttpRequestDocument__language);
            my $localTypeNode = $!jf_document.createElement_1($jsf_TransformHttpRequestDocument__local);
            $!jf_baseNode = $localTypeNode;
            $languageTypeNode.appendChild_1($localTypeNode);
            $contentTypeNode.appendChild_1($languageTypeNode);
            $!jf_document.appendChild_1($contentTypeNode);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.putF_3(self.log_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
            }
            CATCH { default {
                my $jcaughtN70885 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70885, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70885;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70885);
                }
            } }
        }
        self;
    }
    method jinit_TransformHttpRequestDocument_1($searchRequest is copy) {
        self.jinit_Object_0();
        self.initFields_TransformHttpRequestDocument();
        {
            my $contentType = $searchRequest.getContentType_0();
            $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
            my $contentTypeNode = $!jf_document.createElement_1($contentType);
            my $languageTypeNode = $!jf_document.createElement_1($jsf_TransformHttpRequestDocument__language);
            my $localTypeNode = $!jf_document.createElement_1($jsf_TransformHttpRequestDocument__local);
            $!jf_baseNode = $localTypeNode;
            $languageTypeNode.appendChild_1($localTypeNode);
            $contentTypeNode.appendChild_1($languageTypeNode);
            $!jf_document.appendChild_1($contentTypeNode);
            CATCH { default {
                my $jcaughtN71680 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71680, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71680;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71680);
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


JR.register('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument', org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument);

