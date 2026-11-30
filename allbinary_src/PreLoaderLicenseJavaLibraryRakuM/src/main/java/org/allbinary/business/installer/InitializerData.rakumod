# Generated Code Do Not Modify
# package org.allbinary.business.installer
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitializerData;
my $jsf_InitializerData__instance = Any;

class org::allbinary::business::installer::InitializerData is java::lang::Object {
    has $.jf_DBUSER is rw = Any;
    has $.jf_DBPASSWORD is rw = Any;
    has $.jf_ADMINJDBCDRIVER is rw = Any;
    has $.jf_ADMINSCHEMA is rw = Any;
    has $.jf_ADMINSERVER is rw = Any;
    has $.jf_ADMINPORT is rw = Any;
    has $.jf_CUSTOMERJDBCDRIVER is rw = Any;
    has $.jf_CUSTOMERNAME is rw = Any;
    has $.jf_CUSTOMERUSERNAME is rw = Any;
    has $.jf_CUSTOMERPASSWORD is rw = Any;
    has $.jf_CUSTOMERSCHEMA is rw = Any;
    has $.jf_CUSTOMERSERVER is rw = Any;
    has $.jf_CUSTOMERPORT is rw = Any;
    has $.jf_HISTORYJDBCDRIVER is rw = Any;
    has $.jf_HISTORYNAME is rw = Any;
    has $.jf_HISTORYUSERNAME is rw = Any;
    has $.jf_HISTORYPASSWORD is rw = Any;
    has $.jf_HISTORYSCHEMA is rw = Any;
    has $.jf_HISTORYSERVER is rw = Any;
    has $.jf_HISTORYPORT is rw = Any;
    has $.jf_LOGJDBCDRIVER is rw = Any;
    has $.jf_LOGNAME is rw = Any;
    has $.jf_LOGUSERNAME is rw = Any;
    has $.jf_LOGPASSWORD is rw = Any;
    has $.jf_LOGSCHEMA is rw = Any;
    has $.jf_LOGSERVER is rw = Any;
    has $.jf_LOGPORT is rw = Any;
    has $.jf_INVENTORYJDBCDRIVER is rw = Any;
    has $.jf_INVENTORYNAME is rw = Any;
    has $.jf_INVENTORYUSERNAME is rw = Any;
    has $.jf_INVENTORYPASSWORD is rw = Any;
    has $.jf_INVENTORYSCHEMA is rw = Any;
    has $.jf_INVENTORYSERVER is rw = Any;
    has $.jf_INVENTORYPORT is rw = Any;
    has $.jf_STATICPAGESJDBCDRIVER is rw = Any;
    has $.jf_STATICPAGESNAME is rw = Any;
    has $.jf_STATICPAGESUSERNAME is rw = Any;
    has $.jf_STATICPAGESPASSWORD is rw = Any;
    has $.jf_STATICPAGESSCHEMA is rw = Any;
    has $.jf_STATICPAGESSERVER is rw = Any;
    has $.jf_STATICPAGESPORT is rw = Any;

    submethod TWEAK() { $jci_InitializerData or org::allbinary::business::installer::InitializerData.jclinit; }

    method jclinit() {
        return if $jci_InitializerData;
        $jci_InitializerData = True;
        $jsf_InitializerData__instance = JR.c('org::allbinary::business::installer::InitializerData').new.jinit_InitializerData_0();
    }
    method jsget_instance() is rw { $jci_InitializerData or org::allbinary::business::installer::InitializerData.jclinit; $jsf_InitializerData__instance }

    method initFields_InitializerData() {
        $!jf_DBUSER = 'DBUSER';
        $!jf_DBPASSWORD = 'DBPASSWORD';
        $!jf_ADMINJDBCDRIVER = 'ADMIN_JDBCDRIVER';
        $!jf_ADMINSCHEMA = 'ADMINSCHEMA';
        $!jf_ADMINSERVER = 'ADMINSERVER';
        $!jf_ADMINPORT = 'ADMINPORT';
        $!jf_CUSTOMERJDBCDRIVER = 'CUSTOMER_JDBCDRIVER';
        $!jf_CUSTOMERNAME = 'CUSTOMERNAME';
        $!jf_CUSTOMERUSERNAME = 'CUSTOMERUSERNAME';
        $!jf_CUSTOMERPASSWORD = 'CUSTOMERPASSWORD';
        $!jf_CUSTOMERSCHEMA = 'CUSTOMERSCHEMA';
        $!jf_CUSTOMERSERVER = 'CUSTOMERSERVER';
        $!jf_CUSTOMERPORT = 'CUSTOMERPORT';
        $!jf_HISTORYJDBCDRIVER = 'HISTORY_JDBCDRIVER';
        $!jf_HISTORYNAME = 'HISTORYNAME';
        $!jf_HISTORYUSERNAME = 'HISTORYUSERNAME';
        $!jf_HISTORYPASSWORD = 'HISTORYPASSWORD';
        $!jf_HISTORYSCHEMA = 'HISTORYSCHEMA';
        $!jf_HISTORYSERVER = 'HISTORYSERVER';
        $!jf_HISTORYPORT = 'HISTORYPORT';
        $!jf_LOGJDBCDRIVER = 'LOG_JDBCDRIVER';
        $!jf_LOGNAME = 'LOGNAME';
        $!jf_LOGUSERNAME = 'LOGUSERNAME';
        $!jf_LOGPASSWORD = 'LOGPASSWORD';
        $!jf_LOGSCHEMA = 'LOGSCHEMA';
        $!jf_LOGSERVER = 'LOGSERVER';
        $!jf_LOGPORT = 'LOGPORT';
        $!jf_INVENTORYJDBCDRIVER = 'INVENTORY_JDBCDRIVER';
        $!jf_INVENTORYNAME = 'INVENTORYNAME';
        $!jf_INVENTORYUSERNAME = 'INVENTORYUSERNAME';
        $!jf_INVENTORYPASSWORD = 'INVENTORYPASSWORD';
        $!jf_INVENTORYSCHEMA = 'INVENTORYSCHEMA';
        $!jf_INVENTORYSERVER = 'INVENTORYSERVER';
        $!jf_INVENTORYPORT = 'INVENTORYPORT';
        $!jf_STATICPAGESJDBCDRIVER = 'STATICPAGES_JDBCDRIVER';
        $!jf_STATICPAGESNAME = 'STATICPAGESNAME';
        $!jf_STATICPAGESUSERNAME = 'STATICPAGESUSERNAME';
        $!jf_STATICPAGESPASSWORD = 'STATICPAGESPASSWORD';
        $!jf_STATICPAGESSCHEMA = 'STATICPAGESSCHEMA';
        $!jf_STATICPAGESSERVER = 'STATICPAGESSERVER';
        $!jf_STATICPAGESPORT = 'STATICPAGESPORT';
        self;
    }

    method jinit_InitializerData_0() {
        self.jinit_Object_0();
        self.initFields_InitializerData();
        self;
    }
    method getInstance_0() {
        $jci_InitializerData or org::allbinary::business::installer::InitializerData.jclinit;
        return $jsf_InitializerData__instance;
    }
    method getJdbcDriverSolutionInfo_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>');
        $stringBuffer.append_1('1. A JDBC driver you specified is not in your classpath.<br/>');
        $stringBuffer.append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>');
        $stringBuffer.append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>');
        $stringBuffer.append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>');
        $stringBuffer.append_1('2. The JDBC driver you specified does not exit.<br/>');
        $stringBuffer.append_1('Solution: Get a JDBC driver. <br/>');
        $stringBuffer.append_1('3. The JDBC driver you specified is not valid.<br/>');
        $stringBuffer.append_1('Solution: Use a valid JDBC driver.<p/>');
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::business::installer::InitializerData', org::allbinary::business::installer::InitializerData);

