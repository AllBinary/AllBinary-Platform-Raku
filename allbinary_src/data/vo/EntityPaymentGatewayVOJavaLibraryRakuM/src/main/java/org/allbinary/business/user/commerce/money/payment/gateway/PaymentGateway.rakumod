# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface;
my $jci_PaymentGateway;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway is java::lang::Object does org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface {
    has $.jf_storeName is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_enable is rw = Any;
    has $.jf_paymentMethod is rw = Any;
    has $.jf_mode is rw = Any;
    has $.jf_testProtocol is rw = Any;
    has $.jf_testServer is rw = Any;
    has $.jf_testPort is rw = Any;
    has $.jf_testPath is rw = Any;
    has $.jf_serverProtocol is rw = Any;
    has $.jf_server is rw = Any;
    has $.jf_serverPort is rw = Any;
    has $.jf_serverPath is rw = Any;
    has $.jf_timeout is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_proxyProtocol is rw = Any;
    has $.jf_proxyServer is rw = Any;
    has $.jf_proxyPort is rw = Any;
    has $.jf_proxyPath is rw = Any;
    has $.jf_proxyUserName is rw = Any;
    has $.jf_proxyPassword is rw = Any;
    has $.jf_proxyTimeout is rw = Any;
    has $.jf_special1 is rw = Any;
    has $.jf_special2 is rw = Any;
    has $.jf_special3 is rw = Any;
    has $.jf_special4 is rw = Any;
    has $.jf_special5 is rw = Any;
    has $.jf_special6 is rw = Any;
    has $.jf_special7 is rw = Any;
    has $.jf_special8 is rw = Any;
    has $.jf_special9 is rw = Any;
    has $.jf_lastModified is rw = Any;
    has $.jf_timeEntered is rw = Any;

    submethod TWEAK() { $jci_PaymentGateway or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway.jclinit; }

    method jclinit() {
        return if $jci_PaymentGateway;
        $jci_PaymentGateway = True;
    }

    method initFields_PaymentGateway() {
        self;
    }
    method jinit_PaymentGateway_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGateway();
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $empty = $stringUtil.jf_EMPTY_STRING;
        $!jf_storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME.toString_0());
        $!jf_name = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
        $!jf_enable = $stringUtil.getNonNull_1($hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE.toString_0()));
        $!jf_paymentMethod = $stringUtil.getNonNull_1($hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD.toString_0()));
        $!jf_mode = $stringUtil.getNonNull_1($hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_MODE.toString_0()));
        $!jf_testProtocol = $stringUtil.getNonNull_1($hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPROTOCOL.toString_0()));
        $!jf_testServer = $stringUtil.getNonNull_1($hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTSERVER.toString_0()));
        $!jf_testPort = $stringUtil.getNonNull_1($hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPORT.toString_0()));
        $!jf_testPath = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPATH.toString_0());
        if ((!($!jf_testPath).defined)) {
            $!jf_testPath = $empty;
        }
        $!jf_serverProtocol = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPROTOCOL.toString_0());
        if ((!($!jf_serverProtocol).defined)) {
            $!jf_serverProtocol = $empty;
        }
        $!jf_server = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVER.toString_0());
        if ((!($!jf_server).defined)) {
            $!jf_server = $empty;
        }
        $!jf_serverPort = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPORT.toString_0());
        if ((!($!jf_serverPort).defined)) {
            $!jf_serverPort = $empty;
        }
        $!jf_serverPath = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPATH.toString_0());
        if ((!($!jf_serverPath).defined)) {
            $!jf_serverPath = $empty;
        }
        $!jf_userName = $hashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME.toString_0());
        if ((!($!jf_userName).defined)) {
            $!jf_userName = $empty;
        }
        $!jf_password = $hashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD.toString_0());
        if ((!($!jf_password).defined)) {
            $!jf_password = $empty;
        }
        $!jf_timeout = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TIMEOUT.toString_0());
        if ((!($!jf_timeout).defined)) {
            $!jf_timeout = $empty;
        }
        $!jf_proxyProtocol = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPROTOCOL.toString_0());
        if ((!($!jf_proxyProtocol).defined)) {
            $!jf_proxyProtocol = $empty;
        }
        $!jf_proxyServer = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYSERVER.toString_0());
        if ((!($!jf_proxyServer).defined)) {
            $!jf_proxyServer = $empty;
        }
        $!jf_proxyPort = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPORT.toString_0());
        if ((!($!jf_proxyPort).defined)) {
            $!jf_proxyPort = $empty;
        }
        $!jf_proxyPath = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPATH.toString_0());
        if ((!($!jf_proxyPath).defined)) {
            $!jf_proxyPath = $empty;
        }
        $!jf_proxyUserName = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYUSERNAME.toString_0());
        if ((!($!jf_proxyUserName).defined)) {
            $!jf_proxyUserName = $empty;
        }
        $!jf_proxyPassword = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPASSWORD.toString_0());
        if ((!($!jf_proxyPassword).defined)) {
            $!jf_proxyPassword = $empty;
        }
        $!jf_proxyTimeout = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYTIMEOUT.toString_0());
        if ((!($!jf_proxyTimeout).defined)) {
            $!jf_proxyTimeout = $empty;
        }
        $!jf_special1 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL1.toString_0());
        if ((!($!jf_special1).defined)) {
            $!jf_special1 = $empty;
        }
        $!jf_special2 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL2.toString_0());
        if ((!($!jf_special2).defined)) {
            $!jf_special2 = $empty;
        }
        $!jf_special3 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL3.toString_0());
        if ((!($!jf_special3).defined)) {
            $!jf_special3 = $empty;
        }
        $!jf_special4 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL4.toString_0());
        if ((!($!jf_special4).defined)) {
            $!jf_special4 = $empty;
        }
        $!jf_special5 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL5.toString_0());
        if ((!($!jf_special5).defined)) {
            $!jf_special5 = $empty;
        }
        $!jf_special6 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL6.toString_0());
        if ((!($!jf_special6).defined)) {
            $!jf_special6 = $empty;
        }
        $!jf_special7 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL7.toString_0());
        if ((!($!jf_special7).defined)) {
            $!jf_special7 = $empty;
        }
        $!jf_special8 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL8.toString_0());
        if ((!($!jf_special8).defined)) {
            $!jf_special8 = $empty;
        }
        $!jf_special9 = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL9.toString_0());
        if ((!($!jf_special9).defined)) {
            $!jf_special9 = $empty;
        }
        $!jf_lastModified = $hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED.toString_0());
        if ((!($!jf_lastModified).defined)) {
            $!jf_lastModified = $empty;
        }
        $!jf_timeEntered = $hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED.toString_0());
        if ((!($!jf_timeEntered).defined)) {
            $!jf_timeEntered = $empty;
        }
    }
    method getStoreName_0() {
        return $!jf_storeName;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getEnable_0() {
        return $!jf_enable;
    }
    method getPaymentMethod_0() {
        return $!jf_paymentMethod;
    }
    method getMode_0() {
        return $!jf_mode;
    }
    method getTestProtocol_0() {
        return $!jf_testProtocol;
    }
    method getTestServer_0() {
        return $!jf_testServer;
    }
    method getTestPort_0() {
        return $!jf_testPort;
    }
    method getTestPath_0() {
        return $!jf_testPath;
    }
    method getServerProtocol_0() {
        return $!jf_serverProtocol;
    }
    method getServer_0() {
        return $!jf_server;
    }
    method getServerPort_0() {
        return $!jf_serverPort;
    }
    method getServerPath_0() {
        return $!jf_serverPath;
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method getPassword_0() {
        return $!jf_password;
    }
    method getProxyProtocol_0() {
        return $!jf_proxyProtocol;
    }
    method getProxyServer_0() {
        return $!jf_proxyServer;
    }
    method getProxyPath_0() {
        return $!jf_proxyPath;
    }
    method getProxyPort_0() {
        return $!jf_proxyPort;
    }
    method getProxyUserName_0() {
        return $!jf_proxyUserName;
    }
    method getProxyPassword_0() {
        return $!jf_proxyPassword;
    }
    method getTimeout_0() {
        return $!jf_timeout;
    }
    method getProxyTimeout_0() {
        return $!jf_proxyTimeout;
    }
    method getSpecial1_0() {
        return $!jf_special1;
    }
    method getSpecial2_0() {
        return $!jf_special2;
    }
    method getSpecial3_0() {
        return $!jf_special3;
    }
    method getSpecial4_0() {
        return $!jf_special4;
    }
    method getSpecial5_0() {
        return $!jf_special5;
    }
    method getSpecial6_0() {
        return $!jf_special6;
    }
    method getSpecial7_0() {
        return $!jf_special7;
    }
    method getSpecial8_0() {
        return $!jf_special8;
    }
    method getSpecial9_0() {
        return $!jf_special9;
    }
    method getLastModified_0() {
        return $!jf_lastModified;
    }
    method getTimeEntered_0() {
        return $!jf_timeEntered;
    }
    method setEnable_1($value is copy) {
        $!jf_enable = $value;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setPaymentMethod_1($value is copy) {
        $!jf_paymentMethod = $value;
    }
    method setMode_1($value is copy) {
        $!jf_mode = $value;
    }
    method setTestProtocol_1($value is copy) {
        $!jf_testProtocol = $value;
    }
    method setTestServer_1($value is copy) {
        $!jf_testServer = $value;
    }
    method setTestPort_1($value is copy) {
        $!jf_testPort = $value;
    }
    method setTestPath_1($value is copy) {
        $!jf_testPath = $value;
    }
    method setServerProtocol_1($value is copy) {
        $!jf_serverProtocol = $value;
    }
    method setServer_1($value is copy) {
        $!jf_server = $value;
    }
    method setServerPort_1($value is copy) {
        $!jf_serverPort = $value;
    }
    method setServerPath_1($value is copy) {
        $!jf_serverPath = $value;
    }
    method setTimeout_1($value is copy) {
        $!jf_timeout = $value;
    }
    method setUserName_1($value is copy) {
        $!jf_userName = $value;
    }
    method setPassword_1($value is copy) {
        $!jf_password = $value;
    }
    method setProxyProtocol_1($value is copy) {
        $!jf_proxyProtocol = $value;
    }
    method setProxyServer_1($value is copy) {
        $!jf_proxyServer = $value;
    }
    method setProxyPort_1($value is copy) {
        $!jf_proxyPort = $value;
    }
    method setProxyPath_1($value is copy) {
        $!jf_proxyPath = $value;
    }
    method setProxyUserName_1($value is copy) {
        $!jf_proxyUserName = $value;
    }
    method setProxyPassword_1($value is copy) {
        $!jf_proxyPassword = $value;
    }
    method setProxyTimeout_1($value is copy) {
        $!jf_proxyTimeout = $value;
    }
    method setSpecial1_1($value is copy) {
        $!jf_special1 = $value;
    }
    method setSpecial2_1($value is copy) {
        $!jf_special2 = $value;
    }
    method setSpecial3_1($value is copy) {
        $!jf_special3 = $value;
    }
    method setSpecial4_1($value is copy) {
        $!jf_special4 = $value;
    }
    method setSpecial5_1($value is copy) {
        $!jf_special5 = $value;
    }
    method setSpecial6_1($value is copy) {
        $!jf_special6 = $value;
    }
    method setSpecial7_1($value is copy) {
        $!jf_special7 = $value;
    }
    method setSpecial8_1($value is copy) {
        $!jf_special8 = $value;
    }
    method setSpecial9_1($value is copy) {
        $!jf_special9 = $value;
    }
    method setLastModified_1($value is copy) {
        $!jf_lastModified = $value;
    }
    method setTimeEntered_1($value is copy) {
        $!jf_timeEntered = $value;
    }
    method toHashMap_0() {
        return self.toHashMap_1(True);
    }
    method toHashMap_1($isEncrypted is copy) {
        my $paymentGatewayHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $!jf_enable);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME.toString_0(), $!jf_storeName);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), self.getName_0());
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD.toString_0(), $!jf_paymentMethod);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_MODE.toString_0(), $!jf_mode);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPROTOCOL.toString_0(), $!jf_testProtocol);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTSERVER.toString_0(), $!jf_testServer);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPORT.toString_0(), $!jf_testPort);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TESTPATH.toString_0(), $!jf_testPath);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPROTOCOL.toString_0(), $!jf_serverProtocol);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVER.toString_0(), $!jf_server);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPORT.toString_0(), $!jf_serverPort);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SERVERPATH.toString_0(), $!jf_serverPath);
        if ($isEncrypted) {
            my $superCrypt = JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_CRYPTNUM);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME.toString_0(), $superCrypt.encrypt_1($!jf_userName));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD.toString_0(), $superCrypt.encrypt_1($!jf_password));
        } else {
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME.toString_0(), $!jf_userName);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD.toString_0(), $!jf_password);
        }
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_TIMEOUT.toString_0(), $!jf_timeout);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPROTOCOL.toString_0(), $!jf_proxyProtocol);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYSERVER.toString_0(), $!jf_proxyServer);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPORT.toString_0(), $!jf_proxyPort);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPATH.toString_0(), $!jf_proxyPath);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYUSERNAME.toString_0(), $!jf_proxyUserName);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYPASSWORD.toString_0(), $!jf_proxyPassword);
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PROXYTIMEOUT.toString_0(), $!jf_proxyTimeout);
        if ($isEncrypted) {
            my $superCrypt = JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_CRYPTNUM);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL1.toString_0(), $superCrypt.encrypt_1($!jf_special1));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL2.toString_0(), $superCrypt.encrypt_1($!jf_special2));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL3.toString_0(), $superCrypt.encrypt_1($!jf_special3));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL4.toString_0(), $superCrypt.encrypt_1($!jf_special4));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL5.toString_0(), $superCrypt.encrypt_1($!jf_special5));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL6.toString_0(), $superCrypt.encrypt_1($!jf_special6));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL7.toString_0(), $superCrypt.encrypt_1($!jf_special7));
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL8.toString_0(), $superCrypt.encrypt_1($!jf_special8));
        } else {
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL1.toString_0(), $!jf_special1);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL2.toString_0(), $!jf_special2);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL3.toString_0(), $!jf_special3);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL4.toString_0(), $!jf_special4);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL5.toString_0(), $!jf_special5);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL6.toString_0(), $!jf_special6);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL7.toString_0(), $!jf_special7);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL8.toString_0(), $!jf_special8);
            $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_SPECIAL9.toString_0(), $!jf_special9);
        }
        $paymentGatewayHashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED.toString_0(), $!jf_lastModified);
        return $paymentGatewayHashMap;
    }
    method toVector_0() {
        return self.toVector_1(True);
    }
    method toVector_1($isEncrypted is copy) {
        my $updateVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $updateVector.add_1($!jf_enable);
        $updateVector.add_1($!jf_storeName);
        $updateVector.add_1(self.getName_0());
        $updateVector.add_1($!jf_paymentMethod);
        $updateVector.add_1($!jf_mode);
        $updateVector.add_1($!jf_testProtocol);
        $updateVector.add_1($!jf_testServer);
        $updateVector.add_1($!jf_testPort);
        $updateVector.add_1($!jf_testPath);
        $updateVector.add_1($!jf_serverProtocol);
        $updateVector.add_1($!jf_server);
        $updateVector.add_1($!jf_serverPort);
        $updateVector.add_1($!jf_serverPath);
        if ($isEncrypted) {
            my $superCrypt = JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_CRYPTNUM);
            $updateVector.add_1($superCrypt.encrypt_1($!jf_userName));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_password));
        } else {
            $updateVector.add_1($!jf_userName);
            $updateVector.add_1($!jf_password);
        }
        $updateVector.add_1($!jf_timeout);
        $updateVector.add_1($!jf_proxyProtocol);
        $updateVector.add_1($!jf_proxyServer);
        $updateVector.add_1($!jf_proxyPort);
        $updateVector.add_1($!jf_proxyPath);
        $updateVector.add_1($!jf_proxyUserName);
        $updateVector.add_1($!jf_proxyPassword);
        $updateVector.add_1($!jf_proxyTimeout);
        if ($isEncrypted) {
            my $superCrypt = JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_CRYPTNUM);
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special1));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special2));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special3));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special4));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special5));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special6));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special7));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special8));
            $updateVector.add_1($superCrypt.encrypt_1($!jf_special9));
        } else {
            $updateVector.add_1($!jf_special1);
            $updateVector.add_1($!jf_special2);
            $updateVector.add_1($!jf_special3);
            $updateVector.add_1($!jf_special4);
            $updateVector.add_1($!jf_special5);
            $updateVector.add_1($!jf_special6);
            $updateVector.add_1($!jf_special7);
            $updateVector.add_1($!jf_special8);
            $updateVector.add_1($!jf_special9);
        }
        return $updateVector;
    }
    method getKey_0() {
        return JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey').new.jinit_PaymentGatewayPrimaryKey_2(self.getStoreName_0(), self.getName_0());
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway);

