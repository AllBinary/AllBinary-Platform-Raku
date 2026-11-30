# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator;
my $jci_StoreFileGenerator;

class org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator is org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_output is rw = Any;
    has $.jf_fileAbPath is rw = Any;
    has $.jf_file is rw = Any;

    submethod TWEAK() { $jci_StoreFileGenerator or org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator.jclinit; }

    method jclinit() {
        return if $jci_StoreFileGenerator;
        $jci_StoreFileGenerator = True;
        org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator.jclinit;
    }

    method initFields_StoreFileGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_StoreFileGenerator_1($transformInfoInterface is copy) {
        self.jinit_TransformInfoObjectConfigGenerator_0();
        self.initFields_StoreFileGenerator();
        my $httpTransformInfoInterface = $transformInfoInterface;
        my $weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0());
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
        $stringBuffer.append_1($weblisketSession.getStoreName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        my $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $fileName = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_FILE);
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($fileName)) {
            my $transformInfoHttpStoreInterface = $transformInfoInterface;
            $fileName = $transformInfoInterface.getName_0().substring_1(JR.i32($transformInfoHttpStoreInterface.getStoreName_0().length_0() + 1));
            my $outputMappingHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $outputMappingHashMap.put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_PREVIEW, 'Preview');
            $outputMappingHashMap.put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_SMALL_PREVIEW, 'SmallPreview');
            $outputMappingHashMap.put_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $replace = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_1($outputMappingHashMap);
            $fileName = $replace.all_1($fileName);
        }
        if ($stringValidationUtil.isEmpty_1($fileName)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('TransformInfoObjectConfigGenerator FileName Not Specified'));
        }
        my $tempOutput = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_NAME);
        if ($stringValidationUtil.isEmpty_1($tempOutput)) {
            $tempOutput = JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_DEFAULT;
        }
        $!jf_output = $tempOutput;
        if ($stringValidationUtil.isEmpty_1($!jf_output)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('TransformInfoObjectConfigGenerator Output=extension Not Specified'));
        }
        $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($fileName);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
        $stringBuffer.append_1($!jf_output);
        $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($abPath.toString_0(), $stringBuffer.toString_0());
        $!jf_fileAbPath = $abPath;
        $!jf_file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($!jf_fileAbPath);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('File: ') ~ JR.s($!jf_fileAbPath.toString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method process_1($input is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3('Processing', self, $!jf_commonStrings.jf_PROCESS);
        }
        if ((!$!jf_file.exists_0())) {
            $!jf_file.createNewFile_0();
        }
        if ($!jf_file.exists_0()) {
            my $inputStream = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($input.getBytes_0());
            JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().write_2($inputStream, $!jf_file);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Could Not Create: ') ~ JR.s($!jf_fileAbPath.toString_0()))));
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3('Processed', self, $!jf_commonStrings.jf_PROCESS);
        }
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator', org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator);

