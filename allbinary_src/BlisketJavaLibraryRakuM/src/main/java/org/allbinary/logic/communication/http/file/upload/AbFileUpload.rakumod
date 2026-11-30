# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
need org::apache::commons::fileupload::FileUpload;
my $jci_AbFileUpload;

class org::allbinary::logic::communication::http::file::upload::AbFileUpload is org::apache::commons::fileupload::FileUpload {

    submethod TWEAK() { $jci_AbFileUpload or org::allbinary::logic::communication::http::file::upload::AbFileUpload.jclinit; }

    method jclinit() {
        return if $jci_AbFileUpload;
        $jci_AbFileUpload = True;
        org::apache::commons::fileupload::FileUpload.jclinit;
    }

    method initFields_AbFileUpload() {
        self;
    }
    method jinit_AbFileUpload_1($fileItemFactory is copy) {
        self.jinit_FileUpload_1($fileItemFactory);
        self.initFields_AbFileUpload();
        self;
    }
    method getItemIterator_1($request is copy) {
        return self.org::apache::commons::fileupload::FileUpload::getItemIterator_1(JR.c('org::apache::commons::fileupload::servlet::ServletRequestContext').new.jinit_ServletRequestContext_1($request));
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::AbFileUpload', org::allbinary::logic::communication::http::file::upload::AbFileUpload);

