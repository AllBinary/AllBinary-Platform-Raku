# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitDb;

class org::allbinary::business::installer::InitDb is java::lang::Object {
    has $.jf_anyType is rw = Any;
    has $.jf_METHOD_CALL_GET_HOST_NAME is rw = Any;
    has $.jf_METHOD_CALL_ADD_USERS is rw = Any;
    has $.jf_METHOD_CALL_ADD_DATABASES is rw = Any;
    has $.jf_METHOD_CALL_ADD_TABLES is rw = Any;
    has $.jf_METHOD_CALL_TEMP_MAIN_PATH is rw = Any;
    has $.jf_METHOD_CALL_MAIN_PATH is rw = Any;

    submethod TWEAK() { $jci_InitDb or org::allbinary::business::installer::InitDb.jclinit; }

    method jclinit() {
        return if $jci_InitDb;
        $jci_InitDb = True;
    }

    method initFields_InitDb() {
        $!jf_METHOD_CALL_GET_HOST_NAME = 'getHostName';
        $!jf_METHOD_CALL_ADD_USERS = 'addUsers';
        $!jf_METHOD_CALL_ADD_DATABASES = 'addDatabases';
        $!jf_METHOD_CALL_ADD_TABLES = 'addTables';
        $!jf_METHOD_CALL_TEMP_MAIN_PATH = 'useTemporaryMainPath';
        $!jf_METHOD_CALL_MAIN_PATH = 'useNormalMainPath';
        self;
    }
    method jinit_InitDb_0() {
        self.jinit_Object_0();
        self.initFields_InitDb();
        self;
    }
    method jinit_InitDb_1($dbConnectionInfo is copy) {
        self.jinit_Object_0();
        self.initFields_InitDb();
        self;
    }
    method setHelper_1($anyType is copy) {
        $!jf_anyType = $anyType;
    }
    method getHelper_0() {
        return $!jf_anyType;
    }
    method getHostName_0() {
        {
            my $dynamicClass = JR.getClass($!jf_anyType);
            my $method = $dynamicClass.getMethod_2($!jf_METHOD_CALL_GET_HOST_NAME, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN67850 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67850, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67850;
            return Any;
                } else {
                    JR.throw($jcaughtN67850);
                }
            } }
        }
    }
    method addUsers_0() {
        {
            my $dynamicClass = JR.getClass($!jf_anyType);
            my $method = $dynamicClass.getMethod_2($!jf_METHOD_CALL_ADD_USERS, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN68119 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68119, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68119;
            return False;
                } else {
                    JR.throw($jcaughtN68119);
                }
            } }
        }
    }
    method addDatabases_0() {
        {
            my $dynamicClass = JR.getClass($!jf_anyType);
            my $method = $dynamicClass.getMethod_2($!jf_METHOD_CALL_ADD_DATABASES, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN68393 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68393, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68393;
            return False;
                } else {
                    JR.throw($jcaughtN68393);
                }
            } }
        }
    }
    method addTables_0() {
        {
            my $dynamicClass = JR.getClass($!jf_anyType);
            my $method = $dynamicClass.getMethod_2($!jf_METHOD_CALL_ADD_TABLES, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN68667 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68667, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68667;
            return False;
                } else {
                    JR.throw($jcaughtN68667);
                }
            } }
        }
    }
    method useTemporaryMainPath_0() {
        {
            my $dynamicClass = JR.getClass($!jf_anyType);
            my $method = $dynamicClass.getMethod_2($!jf_METHOD_CALL_TEMP_MAIN_PATH, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN68941 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68941, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68941;
            return False;
                } else {
                    JR.throw($jcaughtN68941);
                }
            } }
        }
    }
    method useNormalMainPath_0() {
        {
            my $dynamicClass = JR.getClass($!jf_anyType);
            my $method = $dynamicClass.getMethod_2($!jf_METHOD_CALL_MAIN_PATH, Any);
            my $result = $method.invoke_2($!jf_anyType, Any);
            return $result.booleanValue_0();
            CATCH { default {
                my $jcaughtN69215 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69215, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69215;
            return False;
                } else {
                    JR.throw($jcaughtN69215);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::installer::InitDb', org::allbinary::business::installer::InitDb);

