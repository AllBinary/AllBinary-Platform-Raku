# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument;
my $jci_TransformStoreDocument;

class org::allbinary::logic::visual::transform::data::TransformStoreDocument is org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformStoreDocument or org::allbinary::logic::visual::transform::data::TransformStoreDocument.jclinit; }

    method jclinit() {
        return if $jci_TransformStoreDocument;
        $jci_TransformStoreDocument = True;
        org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument.jclinit;
    }

    method initFields_TransformStoreDocument() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformStoreDocument_2($pageContext is copy, $weblisketSession is copy) {
        self.jinit_TransformHttpRequestDocument_2($pageContext, $weblisketSession);
        self.initFields_TransformStoreDocument();
        {
            my $storeName = $weblisketSession.getStoreName_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Using Session StoreName: ') ~ JR.s($storeName)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
            }
            self.getBaseNode_0().appendChild_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontViewFactory').getInstance_1($storeName).toXmlNode_1(self.getDoc_0()));
            self.getBaseNode_0().appendChild_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($pageContext.getRequest_0()).toXmlNode_1(self.getDoc_0()));
            CATCH { default {
                my $jcaughtN70173 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70173, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70173;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70173);
                }
            } }
        }
        self;
    }
    method jinit_TransformStoreDocument_1($searchRequest is copy) {
        self.jinit_TransformHttpRequestDocument_1($searchRequest);
        self.initFields_TransformStoreDocument();
        {
            self.getBaseNode_0().appendChild_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontViewFactory').getInstance_1($searchRequest.getStoreFront_0().getName_0()).toXmlNode_1(self.getDoc_0()));
            self.getBaseNode_0().appendChild_1($searchRequest.getParams_0().getParamsNode_1(self.getDoc_0()));
            CATCH { default {
                my $jcaughtN70798 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70798, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70798;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70798);
                }
            } }
        }
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::data::TransformStoreDocument', org::allbinary::logic::visual::transform::data::TransformStoreDocument);

