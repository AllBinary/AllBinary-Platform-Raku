# Generated Code Do Not Modify
# package views
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::TransformInterface;
my $jci_CustomUriTransformView;

class views::CustomUriTransformView is java::lang::Object does org::allbinary::logic::visual::transform::TransformInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;
    has $.jf_transformDocumentInterface is rw = Any;
    has $.jf_NO_TYPE is rw = 0;

    submethod TWEAK() { $jci_CustomUriTransformView or views::CustomUriTransformView.jclinit; }

    method jclinit() {
        return if $jci_CustomUriTransformView;
        $jci_CustomUriTransformView = True;
    }

    method initFields_CustomUriTransformView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        $!jf_NO_TYPE = 0;
        self;
    }
    method jinit_CustomUriTransformView_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CustomUriTransformView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setTransformInfoInterface_1($transformInfoInterface);
        self.setTransformDocumentInterface_1(JR.c('org::allbinary::logic::visual::transform::data::TransformDocumentFactory').getInstance_0());
        self;
    }
    method getTypeId_0() {
        return $!jf_NO_TYPE;
    }
    method getTransformInfoInterface_0() {
        return $!jf_transformInfoInterface;
    }
    method setTransformInfoInterface_1($transformInfoInterface is copy) {
        $!jf_transformInfoInterface = $transformInfoInterface;
    }
    method getTransformDocumentInterface_0() {
        return $!jf_transformDocumentInterface;
    }
    method setTransformDocumentInterface_1($transformDocumentInterface is copy) {
        $!jf_transformDocumentInterface = $transformDocumentInterface;
    }
    method toXmlDoc_0() {
        return $!jf_transformDocumentInterface.getDoc_0();
    }
    method getDoc_0() {
        my $document = self.getTransformInfoInterface_0().getDataDocument_0();
        my $dataNode = self.getTransformDocumentInterface_0().getDoc_0().importNode_2($document.getFirstChild_0(), True);
        if ((($dataNode).defined)) {
            self.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1($dataNode);
        }
        return self.getTransformDocumentInterface_0().getDoc_0();
    }
    method view_0() {
        {
            my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getDoc_0());
            my $result = JR.c('org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer').new.jinit_TransformInfoCustomUriTransformer_2($!jf_abeClientInformation, self.getTransformInfoInterface_0()).translate_1($success);
            return $result;
            CATCH { default {
                my $jcaughtN72047 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72047, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72047;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72047);
                }
            } }
        }
    }
}


JR.register('views::CustomUriTransformView', views::CustomUriTransformView);

