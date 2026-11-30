# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
need javax::xml::transform::URIResolver;
my $jci_BasicUriResolver;

class org::allbinary::data::tree::dom::BasicUriResolver is java::lang::Object does javax::xml::transform::URIResolver {
    has $.jf_logUtil is rw = Any;
    has $.jf_uriResolverStrings is rw = Any;
    has $.jf_extension is rw = Any;

    submethod TWEAK() { $jci_BasicUriResolver or org::allbinary::data::tree::dom::BasicUriResolver.jclinit; }

    method jclinit() {
        return if $jci_BasicUriResolver;
        $jci_BasicUriResolver = True;
    }

    method initFields_BasicUriResolver() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_uriResolverStrings = JR.c('org::allbinary::data::tree::dom::URIResolverStrings').getInstance_0();
        self;
    }
    method jinit_BasicUriResolver_1($extension is copy) {
        self.jinit_Object_0();
        self.initFields_BasicUriResolver();
        $!jf_extension = $extension;
        self;
    }
    method getExtension_0() {
        return $!jf_extension;
    }
    method resolve_2($href is copy, $base is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
            $stringBuffer.append_1($href);
            my $abPath = JR.c('org::allbinary::logic::io::path::AbFilePath').new.jinit_AbFilePath_1($stringBuffer.toString_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XMLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_ATTEMPT);
                $stringBuffer.append_1($href);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_BASE);
                $stringBuffer.append_1($base);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_NEW_PATH);
                $stringBuffer.append_1($abPath.toString_0());
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_NOTE);
                $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_URL_GLOBAL);
                $stringBuffer.append_1($!jf_uriResolverStrings.jf_REQUIRED_EXTENSION);
                $stringBuffer.append_1($!jf_extension);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_uriResolverStrings.jf_RESOLVE);
            }
            return JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_ENCRYPTED_EXTENSION).getInputStream_1($abPath));
            CATCH { default {
                my $jcaughtN69677 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69677, JR.c('javax::xml::transform::TransformerException'))) {
                    my $e = $jcaughtN69677;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN69677, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69677;
            JR.throw(JR.c('javax::xml::transform::TransformerException').new.jinit_TransformerException_1($e));
                } else {
                    JR.throw($jcaughtN69677);
                }
            } }
        }
    }
    method toString_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
            $stringBuffer.append_1($!jf_uriResolverStrings.jf_IMPORT_URL);
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70808 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70808, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70808;
            return 'BasicUriResolver - Does not work without webapp path should be changed';
                } else {
                    JR.throw($jcaughtN70808);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::BasicUriResolver', org::allbinary::data::tree::dom::BasicUriResolver);

