# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::BasicTransformerInterface;
my $jci_AbTransformer;

class org::allbinary::logic::visual::transform::AbTransformer is java::lang::Object does org::allbinary::logic::visual::transform::BasicTransformerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;
    has $.jf_inputStream is rw = Any;
    has $.jf_uriResolver is rw = Any;

    submethod TWEAK() { $jci_AbTransformer or org::allbinary::logic::visual::transform::AbTransformer.jclinit; }

    method jclinit() {
        return if $jci_AbTransformer;
        $jci_AbTransformer = True;
    }

    method initFields_AbTransformer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AbTransformer_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_AbTransformer();
        $!jf_transformInfoInterface = $transformInfoInterface;
        self;
    }
    method getTransformInfoInterface_0() {
        return $!jf_transformInfoInterface;
    }
    method setInputStream_1($inputStream is copy) {
        $!jf_inputStream = $inputStream;
    }
    method setURIResolver_1($uriResolver is copy) {
        $!jf_uriResolver = $uriResolver;
    }
    method getInputStream_0() {
        return $!jf_inputStream;
    }
    method getURIResolver_0() {
        return $!jf_uriResolver;
    }
    method getStreamSource_0() {
        return JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(self.getInputStream_0());
    }
    method translate_1($xmlDocumentStr is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XMLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s("xml: \n") ~ JR.s($xmlDocumentStr)), self, 'translate(String xmlDocumentStr)');
            }
            if ((!(self.getURIResolver_0()).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No URIResolver'));
            }
            my $result = JR.c('org::allbinary::data::tree::dom::XslHelper').getInstance_0().translate_3(self.getURIResolver_0(), JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(self.getInputStream_0()), JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('java::io::StringBufferInputStream').new.jinit_StringBufferInputStream_1($xmlDocumentStr)));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('translated xml: ') ~ JR.s($result)), self, 'translate(String xmlDocumentStr)');
            }
            my $transformInfoObjectConfigGeneratorInterface = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory').getInstance_0().getInstance_1(self.getTransformInfoInterface_0());
            return $transformInfoObjectConfigGeneratorInterface.process_1($result);
            CATCH { default {
                my $jcaughtN71215 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71215, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71215;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_transformInfoInterface.log_0(), self, 'translate(document)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71215);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::AbTransformer', org::allbinary::logic::visual::transform::AbTransformer);

