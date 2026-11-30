# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogoImageFileUtil;

class org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil is java::lang::Object {
    has $.jf_directory is rw = Any;
    has $.jf_fileName is rw = Any;
    has $.jf_imageFileAbPath is rw = Any;

    submethod TWEAK() { $jci_LogoImageFileUtil or org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil.jclinit; }

    method jclinit() {
        return if $jci_LogoImageFileUtil;
        $jci_LogoImageFileUtil = True;
    }

    method initFields_LogoImageFileUtil() {
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        self;
    }
    method jinit_LogoImageFileUtil_2($imageAbPath is copy, $imageFile is copy) {
        self.jinit_Object_0();
        self.initFields_LogoImageFileUtil();
        $!jf_fileName = $imageFile;
        $!jf_imageFileAbPath = $imageAbPath;
        self;
    }
    method saveFiles_1($fileItem is copy) {
        if ((!($!jf_fileName).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Image File Name Was Null'));
        }
        if ((!$!jf_directory.create_1($!jf_imageFileAbPath))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to save file to non creatable directory'));
        }
        my $originalImageFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1((JR.s($!jf_imageFileAbPath.toString_0()) ~ JR.s($!jf_fileName)));
        $originalImageFile.createNewFile_0();
        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().write_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($fileItem.get_0()), $originalImageFile);
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil', org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil);

