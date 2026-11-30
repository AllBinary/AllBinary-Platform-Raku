# Generated Code Do Not Modify
# package views
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite;
need org::allbinary::logic::visual::transform::TransformInterface;
my $jci_HttpComponentView;

class views::HttpComponentView is org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite does org::allbinary::logic::visual::transform::TransformInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_domNodeInterfaceVector is rw = Any;
    has $.jf_transformDocumentInterface is rw = Any;
    has $.jf_NO_TYPE is rw = 0;

    submethod TWEAK() { $jci_HttpComponentView or views::HttpComponentView.jclinit; }

    method jclinit() {
        return if $jci_HttpComponentView;
        $jci_HttpComponentView = True;
        org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite.jclinit;
    }

    method initFields_HttpComponentView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        $!jf_NO_TYPE = 0;
        self;
    }
    method jinit_HttpComponentView_1($transformInfoInterface is copy) {
        self.jinit_TransformInfoHttpComposite_1($transformInfoInterface);
        self.initFields_HttpComponentView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_domNodeInterfaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.setTransformDocumentInterface_1(JR.c('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory').getInstance_2(self.getPageContext_0(), self.getWeblisketSession_0()));
        self;
    }
    method getTypeId_0() {
        return $!jf_NO_TYPE;
    }
    method getTransformDocumentInterface_0() {
        return $!jf_transformDocumentInterface;
    }
    method setTransformDocumentInterface_1($transformDocumentInterface is copy) {
        $!jf_transformDocumentInterface = $transformDocumentInterface;
    }
    method addDomNodeInterface_1($domNodeInterface is copy) {
        $!jf_domNodeInterfaceVector.add_1($domNodeInterface);
    }
    method toXmlDoc_0() {
        {
            my $size = $!jf_domNodeInterfaceVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $domNodeInterface = $!jf_domNodeInterfaceVector.get_1($index);
                $!jf_transformDocumentInterface.getBaseNode_0().appendChild_1($domNodeInterface.toXmlNode_1($!jf_transformDocumentInterface.getDoc_0()));
            }
            }
            return self.getTransformDocumentInterface_0().getDoc_0();
            CATCH { default {
                my $jcaughtN72384 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72384, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72384;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toXmlDoc()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72384);
                }
            } }
        }
    }
    method getDoc_0() {
        my $document = self.getTransformInfoInterface_0().getDataDocument_0();
        my $node = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getFirstChildElement_1($document);
        if ((($node).defined)) {
            my $dataNode = self.getTransformDocumentInterface_0().getDoc_0().importNode_2($node, True);
            if ((($dataNode).defined)) {
                self.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1($dataNode);
            }
        }
        return self.getTransformDocumentInterface_0().getDoc_0();
    }
    method view_0() {
        {
            self.toXmlDoc_0();
            my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getDoc_0());
            my $result = JR.c('org::allbinary::logic::visual::transform::BasicTransformer').new.jinit_BasicTransformer_2($!jf_abeClientInformation, self.getTransformInfoInterface_0()).translate_1($success);
            return $result;
            CATCH { default {
                my $jcaughtN73217 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73217, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73217;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73217);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite::getTransformInfoInterface_0();
    }
}


JR.register('views::HttpComponentView', views::HttpComponentView);

