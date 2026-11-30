# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbFileUploadFactory;
my $jsf_AbFileUploadFactory__instance = Any;

class org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AbFileUploadFactory or org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory.jclinit; }

    method jclinit() {
        return if $jci_AbFileUploadFactory;
        $jci_AbFileUploadFactory = True;
        $jsf_AbFileUploadFactory__instance = JR.c('org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory').new.jinit_AbFileUploadFactory_0();
    }
    method jsget_instance() is rw { $jci_AbFileUploadFactory or org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory.jclinit; $jsf_AbFileUploadFactory__instance }

    method initFields_AbFileUploadFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AbFileUploadFactory or org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory.jclinit;
        return $jsf_AbFileUploadFactory__instance;
    }
    method jinit_AbFileUploadFactory_0() {
        self.jinit_Object_0();
        self.initFields_AbFileUploadFactory();
        self;
    }
    method getFileItemStreamList_1($httpServletRequest is copy) {
        {
            my $fileUpload = JR.c('org::allbinary::logic::communication::http::file::upload::AbFileUpload').new.jinit_AbFileUpload_1(JR.c('org::allbinary::logic::communication::http::AbFileItemFactory').new.jinit_AbFileItemFactory_0());
            my $iterator = $fileUpload.getItemIterator_1($httpServletRequest);
            my $items = JR.c('java::util::ArrayList').new.jinit_ArrayList_0();
            while ($iterator.hasNext_0()) {
                my $fileItemStream = $iterator.next_0();
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItemStream);
                my $fileItem = JR.c('org::allbinary::logic::communication::http::file::upload::AbFileItem').new.jinit_AbFileItem_3($fileItemStream.getName_0(), $fileItemStream.getFieldName_0(), JR.c('org::apache::commons::fileupload::FileItemUtil').getInstance_0().getBytes_1($fileItemStream));
                $items.add_1($fileItem);
            }
            return $items;
            CATCH { default {
                my $jcaughtN77741 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77741, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77741;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'get()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN77741);
                }
            } }
        }
    }
    method getFileItemList_1($httpServletRequest is copy) {
        {
            my $abFileUpload = JR.c('org::allbinary::logic::communication::http::file::upload::AbFileUpload').new.jinit_AbFileUpload_1(JR.c('org::allbinary::logic::communication::http::AbFileItemFactory').new.jinit_AbFileItemFactory_0());
            return $abFileUpload.parseRequest_1($httpServletRequest);
            CATCH { default {
                my $jcaughtN78425 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78425, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78425;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'get()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN78425);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory', org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory);

