# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
need org::apache::commons::fileupload::FileItem;
my $jci_AbFileItem;

class org::allbinary::logic::communication::http::file::upload::AbFileItem is java::lang::Object does org::apache::commons::fileupload::FileItem {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_fieldName is rw = Any;
    has $.jf_byteArray is rw = Any;

    submethod TWEAK() { $jci_AbFileItem or org::allbinary::logic::communication::http::file::upload::AbFileItem.jclinit; }

    method jclinit() {
        return if $jci_AbFileItem;
        $jci_AbFileItem = True;
    }

    method initFields_AbFileItem() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AbFileItem_3($name is copy, $fieldName is copy, $byteArray is copy) {
        self.jinit_Object_0();
        self.initFields_AbFileItem();
        $!jf_name = $name;
        $!jf_fieldName = $fieldName;
        $!jf_byteArray = $byteArray;
        self;
    }
    method getInputStream_0() {
        JR.throw(JR.c('java::io::IOException').new.jinit_IOException_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method getContentType_0() {
        return Any;
    }
    method getName_0() {
        return $!jf_name;
    }
    method isInMemory_0() {
        return True;
    }
    method getSize_0() {
        return $!jf_byteArray.elems;
    }
    method get_0() {
        return $!jf_byteArray;
    }
    method getString_1($encoding is copy) {
        return JR.newString($!jf_byteArray, $encoding);
    }
    method getString_0() {
        {
            return JR.c('org::apache::commons::fileupload::FileItemUtil').getInstance_0().getString_1($!jf_byteArray);
            CATCH { default {
                my $jcaughtN72058 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72058, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72058;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getString', $e);
            }
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
                } else {
                    JR.throw($jcaughtN72058);
                }
            } }
        }
    }
    multi method write_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::File')) }) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    multi method write_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method delete_0() {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($!jf_commonStrings.jf_NOT_IMPLEMENTED, 'delete()');
    }
    method getFieldName_0() {
        return $!jf_fieldName;
    }
    method setFieldName_1($name is copy) {
        $!jf_fieldName = $name;
    }
    method isFormField_0() {
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_fieldName)) {
            return False;
        } else {
            return True;
        }
    }
    method setFormField_1($state is copy) {
    }
    method getOutputStream_0() {
        JR.throw(JR.c('java::io::IOException').new.jinit_IOException_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method getHeaders_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method setHeaders_1($fih is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::AbFileItem', org::allbinary::logic::communication::http::file::upload::AbFileItem);

