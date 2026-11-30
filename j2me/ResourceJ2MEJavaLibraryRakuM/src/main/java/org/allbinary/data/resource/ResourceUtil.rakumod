# Generated Code Do Not Modify
# package org.allbinary.data.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResourceUtil;
my $jsf_ResourceUtil__instance = Any;

class org::allbinary::data::resource::ResourceUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit; }

    method jclinit() {
        return if $jci_ResourceUtil;
        $jci_ResourceUtil = True;
        $jsf_ResourceUtil__instance = JR.c('org::allbinary::data::resource::ResourceUtil').new.jinit_ResourceUtil_0();
    }
    method jsget_instance() is rw { $jci_ResourceUtil or org::allbinary::data::resource::ResourceUtil.jclinit; $jsf_ResourceUtil__instance }

    method initFields_ResourceUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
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
        $!jf_logUtil.putF_3(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED, self, 'setLoadingPaths');
    }
    method getResourceAsStream_1($resource is copy) {
        my $inputStream = JR.getClass($resource).getResourceAsStream_1($resource);
        if ((!($inputStream).defined)) {
            $inputStream = self.getResourceAsStreamAtStart_2($resource, 2);
            if ((!($inputStream).defined)) {
                $inputStream = self.getResourceAsStreamAtStart_2($resource, 1);
                if ((!($inputStream).defined)) {
                    my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    my $index = $resource.lastIndexOf_1(47);
                    my $resourcePath = $resource.substring_1(JR.i32($index + 1));
                    $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                    if ((!($inputStream).defined)) {
                        $resourcePath = $resource.substring_1($index);
                        $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                        if ((!($inputStream).defined)) {
                            my $RES = 'res';
                            $resourcePath = $stringMaker.append_1($RES).append_1($resource.substring_1($index)).toString_0();
                            $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                            if ((!($inputStream).defined)) {
                                $stringMaker.delete_2(0, $stringMaker.length_0());
                                $resourcePath = $stringMaker.append_1('/').append_1($RES).append_1($resource.substring_1($index)).toString_0();
                                $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                                my $COLON = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON;
                                if ((!($inputStream).defined)) {
                                    $stringMaker.delete_2(0, $stringMaker.length_0());
                                    $resourcePath = $stringMaker.append_1($RES).append_1($COLON).append_1($resource.substring_1($index)).toString_0();
                                    $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                                    if ((!($inputStream).defined)) {
                                        $stringMaker.delete_2(0, $stringMaker.length_0());
                                        $resourcePath = $stringMaker.append_1($RES).append_1($COLON).append_1($resource.substring_1(JR.i32($index + 1))).toString_0();
                                        $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                                        if ((!($inputStream).defined)) {
                                            my $RESOURCE_STRING = 'resource';
                                            $stringMaker.delete_2(0, $stringMaker.length_0());
                                            $resourcePath = $stringMaker.append_1($RESOURCE_STRING).append_1($COLON).append_1($resource.substring_1($index)).toString_0();
                                            $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                                            if ((!($inputStream).defined)) {
                                                $stringMaker.delete_2(0, $stringMaker.length_0());
                                                $resourcePath = $stringMaker.append_1($RESOURCE_STRING).append_1($COLON).append_1($resource.substring_1(JR.i32($index + 1))).toString_0();
                                                $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
                                                if ((!($inputStream).defined)) {
                                                    $stringMaker.delete_2(0, $stringMaker.length_0());
                                                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringMaker.append_1('Unable to obtain: ').append_1($resource).toString_0()));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return $inputStream;
    }
    method getResourceAsStreamAtStart_2($resource is copy, $startIndex is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $index = $resource.indexOf_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON);
        my $resourcePath = $resource.substring_1(JR.i32($index + $startIndex));
        my $inputStream = JR.getClass($resource).getResourceAsStream_1($resourcePath);
        if ((($inputStream).defined)) {
            return $inputStream;
        }
        return $inputStream;
    }
    method addResource_2($resource is copy, $value is copy) {
    }
}


JR.register('org::allbinary::data::resource::ResourceUtil', org::allbinary::data::resource::ResourceUtil);

