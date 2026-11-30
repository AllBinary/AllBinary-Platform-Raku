# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
need javax::xml::transform::URIResolver;
my $jci_CustomUriResolver;

class org::allbinary::data::tree::dom::CustomUriResolver is java::lang::Object does javax::xml::transform::URIResolver {
    has $.jf_logUtil is rw = Any;
    has $.jf_uriResolverStrings is rw = Any;
    has $.jf_path is rw = Any;
    has $.jf_basicURIResolver is rw = Any;

    submethod TWEAK() { $jci_CustomUriResolver or org::allbinary::data::tree::dom::CustomUriResolver.jclinit; }

    method jclinit() {
        return if $jci_CustomUriResolver;
        $jci_CustomUriResolver = True;
    }

    method initFields_CustomUriResolver() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_uriResolverStrings = JR.c('org::allbinary::data::tree::dom::URIResolverStrings').getInstance_0();
        self;
    }
    method jinit_CustomUriResolver_2($path is copy, $basicURIResolver is copy) {
        self.jinit_Object_0();
        self.initFields_CustomUriResolver();
        $!jf_path = $path;
        $!jf_basicURIResolver = $basicURIResolver;
        self;
    }
    method resolve_2($href is copy, $base is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_path);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
            $stringBuffer.append_1($href);
            my $fileAbPath = JR.c('org::allbinary::logic::io::path::AbFilePath').new.jinit_AbFilePath_1($stringBuffer.toString_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XMLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_ATTEMPT);
                $stringBuffer.append_1($href);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_BASE);
                $stringBuffer.append_1($base);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_NEW_PATH);
                $stringBuffer.append_1($fileAbPath.toString_0());
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_NOTE);
                $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_URL_GLOBAL);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_REQUIRED_EXTENSION);
                $stringBuffer.append_1($!jf_basicURIResolver.getExtension_0());
            }
            return JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_ENCRYPTED_EXTENSION).getInputStream_1($fileAbPath));
            CATCH { default {
                my $jcaughtN69777 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69777, JR.c('javax::xml::transform::TransformerException'))) {
                    my $e = $jcaughtN69777;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69777, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69777;
            JR.throw(JR.c('javax::xml::transform::TransformerException').new.jinit_TransformerException_1($e));
                } else {
                    JR.throw($jcaughtN69777);
                }
            } }
        }
    }
    method toString_0() {
        return $!jf_path;
    }
}


JR.register('org::allbinary::data::tree::dom::CustomUriResolver', org::allbinary::data::tree::dom::CustomUriResolver);

