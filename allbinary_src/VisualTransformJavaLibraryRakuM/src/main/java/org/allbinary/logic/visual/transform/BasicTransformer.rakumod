# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::AbTransformer;
my $jci_BasicTransformer;

class org::allbinary::logic::visual::transform::BasicTransformer is org::allbinary::logic::visual::transform::AbTransformer {
    has $.jf_logUtil is rw = Any;
    has $.jf_streamUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;

    submethod TWEAK() { $jci_BasicTransformer or org::allbinary::logic::visual::transform::BasicTransformer.jclinit; }

    method jclinit() {
        return if $jci_BasicTransformer;
        $jci_BasicTransformer = True;
        org::allbinary::logic::visual::transform::AbTransformer.jclinit;
    }

    method initFields_BasicTransformer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
        self;
    }
    method jinit_BasicTransformer_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        self.jinit_AbTransformer_1($transformInfoInterface);
        self.initFields_BasicTransformer();
        $!jf_abeClientInformation = $abeClientInformation;
        self.setTemplateAsInputStream_0();
        self;
    }
    method setEncryptedTemplateFileAsInputStream_1($file is copy) {
        my $outputStream = Any;
        my $inputStream = Any;
        {
            LEAVE {
            $!jf_streamUtil.close_1($outputStream);
            $!jf_streamUtil.close_1($inputStream);; Nil; }
            $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            $inputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
            $outputStream = $!jf_streamUtil.get_3($inputStream, $outputStream, JR.newArray(16384, 0));
            my $abCrypt = JR.c('org::allbinary::logic::control::crypt::jcehelper::AbCrypt').new.jinit_AbCrypt_2(JR.c('org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory').jsget_DESEDE, JR.c('org::allbinary::logic::system::security::AbKeys').getInstance_0().getKey_2($!jf_abeClientInformation, $file.getAbsolutePath_0()));
            my $decrypted = $abCrypt.decrypt_1($outputStream.toByteArray_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s("Decrypted Template: \n") ~ JR.str(JR.newString($decrypted))), self, 'setEncryptedTemplateFileAsInputStream(file)');
            }
            self.setInputStream_1(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($decrypted));
            self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::BasicUriResolver').new.jinit_BasicUriResolver_1(JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_ENCRYPTED_EXTENSION));
            CATCH { default {
                my $jcaughtN73428 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73428, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73428;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Failed to get Encrypted File: ');
                $stringBuffer.append_1($file.getPath_0());
                $stringBuffer.append_1(" \nName:");
                $stringBuffer.append_1($file.getName_0());
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, 'setEncryptedTemplateFileAsInputStream()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73428);
                }
            } }
        }
    }
    method setEncryptedTemplateAsInputStream_0() {
        my $outputStream = Any;
        my $inputStream = Any;
        {
            LEAVE {
            $!jf_streamUtil.close_1($outputStream);
            $!jf_streamUtil.close_1($inputStream);; Nil; }
            $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            $inputStream = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1(self.getTransformInfoInterface_0().getTemplate_0().getBytes_0());
            $outputStream = $!jf_streamUtil.get_3($inputStream, $outputStream, JR.newArray(16384, 0));
            my $abCrypt = JR.c('org::allbinary::logic::control::crypt::jcehelper::AbCrypt').new.jinit_AbCrypt_2(JR.c('org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory').jsget_DESEDE, JR.c('org::allbinary::logic::system::security::AbKeys').getInstance_0().getKey_2($!jf_abeClientInformation, self.getTransformInfoInterface_0().getName_0()));
            my $decrypted = $abCrypt.decrypt_1($outputStream.toByteArray_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s("Decrypted Template: \n") ~ JR.s($decrypted.toString_0())), self, 'setEncryptedTemplateAsInputStream()');
            }
            self.setInputStream_1(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($decrypted));
            self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::BasicUriResolver').new.jinit_BasicUriResolver_1(JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_ENCRYPTED_EXTENSION));
            CATCH { default {
                my $jcaughtN74571 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74571, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74571;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4((JR.s('Failed to set with template: ') ~ JR.str(self.getTransformInfoInterface_0().getTemplateFilePath_0())), self, 'setEncryptedTemplateFileAsInputStream()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74571);
                }
            } }
        }
    }
    method setTemplateAsInputStream_0() {
        my $inputStream = Any;
        my $outputStream = Any;
        {
            LEAVE {
            $!jf_streamUtil.close_1($outputStream);
            $!jf_streamUtil.close_1($inputStream);; Nil; }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3(self.getTransformInfoInterface_0().log_0(), self, 'setTemplateAsInputStream()');
            }
            my $transformInfoTemplateData = JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0();
            my $pathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
            if (((self.getTransformInfoInterface_0().getTemplateFilePath_0()).defined)) {
                my $extension = $pathUtil.getExtensionWithAbPath_1(self.getTransformInfoInterface_0().getTemplateFilePath_0());
                my $filePath = $pathUtil.getWithoutExtensionWithAbPath_1(self.getTransformInfoInterface_0().getTemplateFilePath_0());
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                    $!jf_logUtil.putF_3(self.getTransformInfoInterface_0().log_0(), self, 'setTemplateAsInputStream()');
                }
                if (($extension.compareTo_1($transformInfoTemplateData.jf_UNCRYPTED_EXTENSION) == 0)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1($filePath);
                    $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
                    $stringBuffer.append_1($transformInfoTemplateData.jf_ENCRYPTED_EXTENSION);
                    my $encFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($stringBuffer.toString_0());
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                        $!jf_logUtil.putF_3(self.getTransformInfoInterface_0().log_0(), self, 'setTemplateAsInputStream()');
                    }
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                        $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('Encrypted Template File isFile=');
                        $stringBuffer.appendboolean_1($encFile.isFile_0());
                        $stringBuffer.append_1("\nEncTemplateFilePath: ");
                        $stringBuffer.append_1($encFile.getPath_0());
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'setTemplateAsInputStream()');
                    }
                    if ($encFile.isFile_0()) {
                        self.setEncryptedTemplateFileAsInputStream_1($encFile);
                        return;
                    } else {
                        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1(self.getTransformInfoInterface_0().getTemplateFilePath_0());
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                            $!jf_logUtil.putF_3(self.getTransformInfoInterface_0().log_0(), self, 'setTemplateAsInputStream()');
                        }
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                            $!jf_logUtil.putF_3((JR.s('Template File isFile=') ~ JR.str($file.isFile_0())), self, 'setTemplateAsInputStream()');
                        }
                        if ($file.isFile_0()) {
                            $inputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
                            $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
                            $outputStream = $!jf_streamUtil.get_3($inputStream, $outputStream, JR.newArray(16384, 0));
                            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                                $!jf_logUtil.putF_3((JR.s('Template: ') ~ JR.s($outputStream.toString_0())), self, 'getTemplateAsInputStream()');
                            }
                            self.setInputStream_1(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($outputStream.toByteArray_0()));
                            self.setURIResolver_1(JR.c('org::allbinary::data::tree::dom::BasicUriResolver').new.jinit_BasicUriResolver_1($transformInfoTemplateData.jf_UNCRYPTED_EXTENSION));
                            return;
                        }
                    }
                } elsif (($extension.compareTo_1($transformInfoTemplateData.jf_ENCRYPTED_EXTENSION) == 0)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1($filePath);
                    $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
                    $stringBuffer.append_1($transformInfoTemplateData.jf_ENCRYPTED_EXTENSION);
                    my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($stringBuffer.toString_0());
                    if ($file.isFile_0()) {
                        self.setEncryptedTemplateFileAsInputStream_1($file);
                    }
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('View Template File Type Is Not Recognized: ') ~ JR.str(self.getTransformInfoInterface_0().getTemplateFilePath_0()))));
                }
            } else {
                self.setEncryptedTemplateAsInputStream_0();
            }
            CATCH { default {
                my $jcaughtN75535 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75535, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75535;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4('Failed to get Template Data', self, 'setTemplateAsInputStream()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75535);
                }
            } }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Error setTemplateAsInputStream()'));
    }
}


JR.register('org::allbinary::logic::visual::transform::BasicTransformer', org::allbinary::logic::visual::transform::BasicTransformer);

