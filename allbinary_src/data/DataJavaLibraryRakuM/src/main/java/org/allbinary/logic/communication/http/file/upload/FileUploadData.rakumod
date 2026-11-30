# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileUploadData;
my $jsf_FileUploadData__instance = Any;

class org::allbinary::logic::communication::http::file::upload::FileUploadData is java::lang::Object {
    has $.jf_FILE is rw = Any;
    has $.jf_UPLOAD_TO_FILE_PATH is rw = Any;
    has $.jf_FILE_DATA is rw = Any;

    submethod TWEAK() { $jci_FileUploadData or org::allbinary::logic::communication::http::file::upload::FileUploadData.jclinit; }

    method jclinit() {
        return if $jci_FileUploadData;
        $jci_FileUploadData = True;
        $jsf_FileUploadData__instance = JR.c('org::allbinary::logic::communication::http::file::upload::FileUploadData').new.jinit_FileUploadData_0();
    }
    method jsget_instance() is rw { $jci_FileUploadData or org::allbinary::logic::communication::http::file::upload::FileUploadData.jclinit; $jsf_FileUploadData__instance }

    method initFields_FileUploadData() {
        $!jf_FILE = 'download_file_permissions.xml';
        $!jf_UPLOAD_TO_FILE_PATH = 'FILE_UPLOAD_UPLOAD_TO_FILE_PATH';
        $!jf_FILE_DATA = 'FILE_UPLOAD_FILE_DATA';
        self;
    }

    method jinit_FileUploadData_0() {
        self.jinit_Object_0();
        self.initFields_FileUploadData();
        self;
    }
    method getInstance_0() {
        $jci_FileUploadData or org::allbinary::logic::communication::http::file::upload::FileUploadData.jclinit;
        return $jsf_FileUploadData__instance;
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::FileUploadData', org::allbinary::logic::communication::http::file::upload::FileUploadData);

