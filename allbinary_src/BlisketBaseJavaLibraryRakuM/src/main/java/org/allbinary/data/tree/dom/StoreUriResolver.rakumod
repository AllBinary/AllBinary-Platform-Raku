# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
need javax::xml::transform::URIResolver;
my $jci_StoreUriResolver;

class org::allbinary::data::tree::dom::StoreUriResolver is java::lang::Object does javax::xml::transform::URIResolver {
    has $.jf_logUtil is rw = Any;
    has $.jf_uriResolverStrings is rw = Any;
    has $.jf_basicURIResolver is rw = Any;
    has $.jf_parentTransformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_StoreUriResolver or org::allbinary::data::tree::dom::StoreUriResolver.jclinit; }

    method jclinit() {
        return if $jci_StoreUriResolver;
        $jci_StoreUriResolver = True;
    }

    method initFields_StoreUriResolver() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_uriResolverStrings = JR.c('org::allbinary::data::tree::dom::URIResolverStrings').getInstance_0();
        self;
    }
    method jinit_StoreUriResolver_2($parentTransformInfoInterface is copy, $basicURIResolver is copy) {
        self.jinit_Object_0();
        self.initFields_StoreUriResolver();
        $!jf_parentTransformInfoInterface = $parentTransformInfoInterface;
        $!jf_basicURIResolver = $basicURIResolver;
        self;
    }
    method resolve_2($href is copy, $base is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $transformInfoHttpStoreInterface = $!jf_parentTransformInfoInterface;
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()).append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH).append_1($transformInfoHttpStoreInterface.getStoreName_0()).append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR).append_1($href);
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
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_uriResolverStrings.jf_RESOLVE);
            }
            return JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_ENCRYPTED_EXTENSION).getInputStream_1($fileAbPath));
            CATCH { default {
                my $jcaughtN70590 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70590, JR.c('javax::xml::transform::TransformerException'))) {
                    my $e = $jcaughtN70590;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70590, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70590;
            JR.throw(JR.c('javax::xml::transform::TransformerException').new.jinit_TransformerException_1($e));
                } else {
                    JR.throw($jcaughtN70590);
                }
            } }
        }
    }
    method toString_0() {
        {
            return (JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH))) ~ JR.s('{Store Name if Any}/{import url}'));
            CATCH { default {
                my $jcaughtN71824 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71824, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71824;
            return 'StoreUriResolver - Does not work without webapp path should be changed';
                } else {
                    JR.throw($jcaughtN71824);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::StoreUriResolver', org::allbinary::data::tree::dom::StoreUriResolver);

