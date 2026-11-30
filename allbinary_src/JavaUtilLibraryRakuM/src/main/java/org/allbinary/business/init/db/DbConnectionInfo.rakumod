# Generated Code Do Not Modify
# package org.allbinary.business.init.db
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::db::DatabaseConnectionInfoInterface;
my $jci_DbConnectionInfo;

class org::allbinary::business::init::db::DbConnectionInfo is java::lang::Object does org::allbinary::business::init::db::DatabaseConnectionInfoInterface {
    has $.jf_jdbcDriver is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_schema is rw = Any;
    has $.jf_server is rw = Any;
    has $.jf_port is rw = Any;
    has $.jf_url is rw = Any;
    has $.jf_host is rw = Any;
    has $.jf_SCHEMA_SEP is rw = Any;
    has $.jf_USER_NAME_KEY is rw = Any;
    has $.jf_PASSWORD_KEY is rw = Any;

    submethod TWEAK() { $jci_DbConnectionInfo or org::allbinary::business::init::db::DbConnectionInfo.jclinit; }

    method jclinit() {
        return if $jci_DbConnectionInfo;
        $jci_DbConnectionInfo = True;
    }

    method initFields_DbConnectionInfo() {
        $!jf_SCHEMA_SEP = '://';
        $!jf_USER_NAME_KEY = '?user=';
        $!jf_PASSWORD_KEY = '&password=';
        self;
    }
    method jinit_DbConnectionInfo_0() {
        self.jinit_Object_0();
        self.initFields_DbConnectionInfo();
        self;
    }
    method updateUrl_0() {
        self.updateHost_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.getHost_0());
        $stringBuffer.append_1(self.getName_0());
        $stringBuffer.append_1(self.getUserNameKey_0());
        $stringBuffer.append_1(self.getUserName_0());
        $stringBuffer.append_1(self.getPasswordKey_0());
        $stringBuffer.append_1(self.getPassword_0());
        $!jf_url = $stringBuffer.toString_0();
    }
    method getUrl_0() {
        return $!jf_url;
    }
    method getJdbcDriver_0() {
        return $!jf_jdbcDriver;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method getPassword_0() {
        return $!jf_password;
    }
    method updateHost_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.getSchema_0());
        $stringBuffer.append_1($!jf_SCHEMA_SEP);
        $stringBuffer.append_1(self.getServer_0());
        if ((((self.getPort_0()).defined) && (self.getPort_0().length_0() > 1))) {
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON);
            $stringBuffer.append_1(self.getPort_0());
        }
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $!jf_host = $stringBuffer.toString_0();
    }
    method getHost_0() {
        return $!jf_host;
    }
    method getSchema_0() {
        return $!jf_schema;
    }
    method getServer_0() {
        return $!jf_server;
    }
    method getPort_0() {
        return $!jf_port;
    }
    method setJdbcDriver_1($value is copy) {
        $!jf_jdbcDriver = $value;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
        self.updateUrl_0();
    }
    method setUserName_1($value is copy) {
        $!jf_userName = $value;
        self.updateUrl_0();
    }
    method setPassword_1($value is copy) {
        $!jf_password = $value;
        self.updateUrl_0();
    }
    method setSchema_1($value is copy) {
        $!jf_schema = $value;
        self.updateUrl_0();
    }
    method setServer_1($value is copy) {
        $!jf_server = $value;
        self.updateUrl_0();
    }
    method setPort_1($value is copy) {
        $!jf_port = $value;
        self.updateUrl_0();
    }
    method getUserNameKey_0() {
        return $!jf_USER_NAME_KEY;
    }
    method getPasswordKey_0() {
        return $!jf_PASSWORD_KEY;
    }
}


JR.register('org::allbinary::business::init::db::DbConnectionInfo', org::allbinary::business::init::db::DbConnectionInfo);

