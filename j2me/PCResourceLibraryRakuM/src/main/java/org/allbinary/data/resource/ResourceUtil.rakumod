# Generated Code Do Not Modify
# package org.allbinary.data.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResourceUtil;
my $jsf_ResourceUtil__instance = Any;

class org::allbinary::data::resource::ResourceUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_path is rw = Any;
    has $.jf_ext is rw = Any;

    submethod TWEAK() { $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit; }

    method jclinit() {
        return if $jci_ResourceUtil;
        $jci_ResourceUtil = True;
        $jsf_ResourceUtil__instance = JR.c('org::allbinary::data::resource::ResourceUtil').new.jinit_ResourceUtil_0();
    }
    method jsget_instance() is rw { $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit; $jsf_ResourceUtil__instance }

    method initFields_ResourceUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_path = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_ext = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method getInstance_0() {
        $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit;
        return $jsf_ResourceUtil__instance;
    }
    method jinit_ResourceUtil_0() {
        self.jinit_Object_0();
        self.initFields_ResourceUtil();
        self;
    }
    method setLoadingPaths_2($path is copy, $ext is copy) {
        $!jf_path = $path;
        $!jf_ext = $ext;
    }
    method setClassLoader_1($classLoader is copy) {
    }
    method getResourceAsStream_1($resource is copy) {
        my $inputStream = self.getResourceAsStreamAtStart_2($resource, 2);
        if ((!($inputStream).defined)) {
            $inputStream = self.getResourceAsStreamAtStart_2($resource, 1);
            if ((!($inputStream).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Unable to obtain: ').append_1($resource).toString_0()));
            }
        }
        return $inputStream;
    }
    method getResourceAsStreamAtStart_2($resource is copy, $startIndex is copy) {
        my $inputStream = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_path).append_1($resource).append_1($!jf_ext).toString_0());
        if ((($inputStream).defined)) {
            my $byteArray = JR.newArray($inputStream.available_0(), 0);
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().getByteArray_3($inputStream, JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0(), $byteArray);
            return JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($byteArray);
        }
        return $inputStream;
    }
    method addResource_2($resource is copy, $value is copy) {
    }
}


JR.register('org::allbinary::data::resource::ResourceUtil', org::allbinary::data::resource::ResourceUtil);

