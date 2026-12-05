# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImagePersistanceUtil;
my $jsf_ImagePersistanceUtil__instance = Any;

class org::allbinary::media::image::ImagePersistanceUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_ImagePersistanceUtil or org::allbinary::media::image::ImagePersistanceUtil.jclinit; }

    method jclinit() {
        return if $jci_ImagePersistanceUtil;
        $jci_ImagePersistanceUtil = True;
        $jsf_ImagePersistanceUtil__instance = JR.c('org::allbinary::media::image::ImagePersistanceUtil').new.jinit_ImagePersistanceUtil_0();
    }
    method jsget_instance() is rw { $jci_ImagePersistanceUtil or org::allbinary::media::image::ImagePersistanceUtil.jclinit; $jsf_ImagePersistanceUtil__instance }

    method initFields_ImagePersistanceUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_ImagePersistanceUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImagePersistanceUtil();
        self;
    }
    method getInstance_0() {
        $jci_ImagePersistanceUtil or org::allbinary::media::image::ImagePersistanceUtil.jclinit;
        return $jsf_ImagePersistanceUtil__instance;
    }
    method saveWithBatik_2($file is copy, $bufferedImage is copy) {
        my $batikPNGImageWriter = JR.c('org::apache::batik::ext::awt::image::codec::png::PNGImageWriter').new.jinit_PNGImageWriter_0();
        my $fileOutputStream = JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFile_1($file);
        {
            LEAVE {
            $fileOutputStream.flush_0();
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($fileOutputStream);; Nil; }
            $batikPNGImageWriter.writeImage_2($bufferedImage, $fileOutputStream);
        }
        $!jf_logUtil.putF_3((JR.s('Wrote Image: ') ~ JR.s($file.getAbsolutePath_0())), self, $!jf_commonStrings.jf_SAVE);
    }
    multi method saveWithImageIO_2($filePath is copy where { !.defined || $_ ~~ Str }, $bufferedImage is copy where { !.defined || JR.instanceOf($_, JR.c('java::awt::image::BufferedImage')) }) {
        self.saveWithImageIO_2(JR.c('java::io::File').new.jinit_File_1($filePath), $bufferedImage);
    }
    multi method saveWithImageIO_2($file is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::File')) }, $bufferedImage is copy where { !.defined || JR.instanceOf($_, JR.c('java::awt::image::BufferedImage')) }) {
        my $writer = Any;
        my $ios = Any;
        {
            LEAVE {
            {
                if ((($ios).defined)) {
                    $ios.flush_0();
                    {
                        if ((($ios).defined)) {
                            $!jf_logUtil.putF_3($ios.toString_0(), $ios, $!jf_commonStrings.jf_CLOSE);
                            $ios.close_0();
                        }
                        CATCH { default {
                            my $jcaughtN69846 = JR.caught($_);
                            if (JR.instanceOf($jcaughtN69846, JR.c('java::lang::Exception'))) {
                                my $e = $jcaughtN69846;
                        $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, $ios, $!jf_commonStrings.jf_CLOSE, $e);
                            } else {
                                JR.throw($jcaughtN69846);
                            }
                        } }
                    }
                }
                if ((($writer).defined)) {
                    $writer.dispose_0();
                }
                CATCH { default {
                    my $jcaughtN69794 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN69794, JR.c('java::io::IOException'))) {
                        my $e2 = $jcaughtN69794;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_SAVE, $e2);
                    } else {
                        JR.throw($jcaughtN69794);
                    }
                } }
            }; Nil; }
            my $iter = JR.c('javax::imageio::ImageIO').getImageWritersByFormatName_1('jpeg');
            if ((!$iter.hasNext_0())) {
                $!jf_logUtil.putF_3('Unable to save image to jpeg file type.', self, $!jf_commonStrings.jf_SAVE);
                return;
            }
            $writer = $iter.next_0();
            $ios = JR.c('javax::imageio::ImageIO').createImageOutputStream_1($file);
            $writer.setOutput_1($ios);
            my $iwp = $writer.getDefaultWriteParam_0();
            $iwp.setCompressionMode_1(JR.c('javax::imageio::ImageWriteParam').jsget_MODE_EXPLICIT);
            $iwp.setCompressionQuality_1(JR.f32(0.95e0));
            $writer.write_3(Any, JR.c('javax::imageio::IIOImage').new.jinit_IIOImage_3($bufferedImage, Any, Any), $iwp);
            $!jf_logUtil.putF_3((JR.s('Wrote Image: ') ~ JR.s($file.getAbsolutePath_0())), self, $!jf_commonStrings.jf_SAVE);
            CATCH { default {
                my $jcaughtN69786 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69786, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69786;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_SAVE, $e);
                } else {
                    JR.throw($jcaughtN69786);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::ImagePersistanceUtil', org::allbinary::media::image::ImagePersistanceUtil);

