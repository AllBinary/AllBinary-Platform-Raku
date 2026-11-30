# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefronts::BasicStoreFrontInterface;
my $jci_BasicStoreFront;

class org::allbinary::business::context::modules::storefronts::BasicStoreFront is java::lang::Object does org::allbinary::business::context::modules::storefronts::BasicStoreFrontInterface {
    has $.jf_name is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_basketName is rw = Any;
    has $.jf_homeHostName is rw = Any;
    has $.jf_homeHostNamePath is rw = Any;
    has $.jf_hostName is rw = Any;
    has $.jf_hostNamePath is rw = Any;
    has $.jf_testHomeHostName is rw = Any;
    has $.jf_testHomeHostNamePath is rw = Any;
    has $.jf_testHostName is rw = Any;
    has $.jf_testHostNamePath is rw = Any;
    has $.jf_imagePath is rw = Any;
    has $.jf_staticPath is rw = Any;
    has $.jf_categoryPath is rw = Any;
    has $.jf_inventoryControl is rw = Any;
    has $.jf_subStores is rw = Any;
    has $.jf_tagLocation is rw = Any;
    has $.jf_packageLocation is rw = Any;
    has $.jf_ftp is rw = Any;
    has $.jf_ftpPath is rw = Any;
    has $.jf_ftpUserName is rw = Any;
    has $.jf_ftpPassword is rw = Any;
    has $.jf_testFtp is rw = Any;
    has $.jf_testFtpPath is rw = Any;
    has $.jf_testFtpUserName is rw = Any;
    has $.jf_testFtpPassword is rw = Any;
    has $.jf_timeCreated is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_BasicStoreFront or org::allbinary::business::context::modules::storefronts::BasicStoreFront.jclinit; }

    method jclinit() {
        return if $jci_BasicStoreFront;
        $jci_BasicStoreFront = True;
    }

    method initFields_BasicStoreFront() {
        self;
    }
    method jinit_BasicStoreFront_0() {
        self.jinit_Object_0();
        self.initFields_BasicStoreFront();
        self;
    }
    method jinit_BasicStoreFront_1($storeHashMap is copy) {
        self.jinit_Object_0();
        self.initFields_BasicStoreFront();
        my $storeFrontData = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0();
        $!jf_name = $storeHashMap.get_1($storeFrontData.jf_NAME);
        $!jf_userName = $storeHashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $!jf_basketName = $storeHashMap.get_1($storeFrontData.jf_NAME);
        $!jf_homeHostName = $storeHashMap.get_1($storeFrontData.jf_HOMEHOSTNAME);
        $!jf_homeHostNamePath = $storeHashMap.get_1($storeFrontData.jf_HOMEHOSTNAMEPATH);
        $!jf_hostName = $storeHashMap.get_1($storeFrontData.jf_HOSTNAME);
        $!jf_hostNamePath = $storeHashMap.get_1($storeFrontData.jf_HOSTNAMEPATH);
        $!jf_testHomeHostName = $storeHashMap.get_1($storeFrontData.jf_TESTHOMEHOSTNAME);
        $!jf_testHomeHostNamePath = $storeHashMap.get_1($storeFrontData.jf_TESTHOMEHOSTNAMEPATH);
        $!jf_testHostName = $storeHashMap.get_1($storeFrontData.jf_TESTHOSTNAME);
        $!jf_testHostNamePath = $storeHashMap.get_1($storeFrontData.jf_TESTHOSTNAMEPATH);
        $!jf_imagePath = $storeHashMap.get_1($storeFrontData.jf_IMAGEPATH);
        $!jf_staticPath = $storeHashMap.get_1($storeFrontData.jf_STATICPATH);
        $!jf_categoryPath = $storeHashMap.get_1($storeFrontData.jf_CATEGORYPATH);
        $!jf_inventoryControl = $storeHashMap.get_1($storeFrontData.jf_INVENTORYCONTROL);
        $!jf_subStores = $storeHashMap.get_1($storeFrontData.jf_SUBSTORES);
        $!jf_tagLocation = $storeHashMap.get_1($storeFrontData.jf_TAGLOCATION);
        $!jf_packageLocation = $storeHashMap.get_1($storeFrontData.jf_PACKAGELOCATION);
        $!jf_ftp = $storeHashMap.get_1($storeFrontData.jf_FTP);
        $!jf_ftpPath = $storeHashMap.get_1($storeFrontData.jf_FTPPATH);
        $!jf_ftpUserName = $storeHashMap.get_1($storeFrontData.jf_FTPUSERNAME);
        $!jf_ftpPassword = $storeHashMap.get_1($storeFrontData.jf_FTPPASSWORD);
        $!jf_testFtp = $storeHashMap.get_1($storeFrontData.jf_TESTFTP);
        $!jf_testFtpPath = $storeHashMap.get_1($storeFrontData.jf_TESTFTPPATH);
        $!jf_testFtpUserName = $storeHashMap.get_1($storeFrontData.jf_TESTFTPUSERNAME);
        $!jf_testFtpPassword = $storeHashMap.get_1($storeFrontData.jf_TESTFTPPASSWORD);
        $!jf_timeCreated = $storeHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $storeHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
        self;
    }
    method getTestHtmlPath_0() {
        return JR.arith('PLUS', JR.c('org::allbinary::globals::URLGLOBALS').getTestHtmlPath_0(), self.getCurrentHostNamePath_0());
    }
    method getCurrentHostName_0() {
        my $location = Any;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHostName_0();
        } else {
            $location = self.getHostName_0();
        }
        return $location;
    }
    method getCurrentHostNamePath_0() {
        my $location = Any;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHostNamePath_0();
        } else {
            $location = self.getHostNamePath_0();
        }
        return $location;
    }
    method getCurrentHomeHostName_0() {
        my $location = Any;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHomeHostName_0();
        } else {
            $location = self.getHomeHostName_0();
        }
        return $location;
    }
    method getCurrentHomeHostNamePath_0() {
        my $location = Any;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHomeHostNamePath_0();
        } else {
            $location = self.getHomeHostNamePath_0();
        }
        return $location;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method getBasketName_0() {
        return $!jf_basketName;
    }
    method getHomeHostName_0() {
        return $!jf_homeHostName;
    }
    method getHomeHostNamePath_0() {
        return $!jf_homeHostNamePath;
    }
    method getHostName_0() {
        return $!jf_hostName;
    }
    method getHostNamePath_0() {
        return $!jf_hostNamePath;
    }
    method getTestHomeHostName_0() {
        return $!jf_testHomeHostName;
    }
    method getTestHomeHostNamePath_0() {
        return $!jf_testHomeHostNamePath;
    }
    method getTestHostName_0() {
        return $!jf_testHostName;
    }
    method getTestHostNamePath_0() {
        return $!jf_testHostNamePath;
    }
    method getStaticPath_0() {
        return $!jf_staticPath;
    }
    method getCategoryPath_0() {
        return $!jf_categoryPath;
    }
    method getInventoryControl_0() {
        return $!jf_inventoryControl;
    }
    method getSubStores_0() {
        {
            my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SEMICOLON);
            my $subStoreVector = $tokenizer.getTokensFromString_2($!jf_subStores, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            return $subStoreVector;
            CATCH { default {
                my $jcaughtN72315 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72315, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72315;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72315);
                }
            } }
        }
    }
    method getTagLocation_0() {
        return $!jf_tagLocation;
    }
    method getPackageLocation_0() {
        return $!jf_packageLocation;
    }
    method getFtp_0() {
        return $!jf_ftp;
    }
    method getFtpUserName_0() {
        return $!jf_ftpUserName;
    }
    method getFtpPassword_0() {
        return $!jf_ftpPassword;
    }
    method getTestFtp_0() {
        return $!jf_testFtp;
    }
    method getTestFtpUserName_0() {
        return $!jf_testFtpUserName;
    }
    method getTestFtpPassword_0() {
        return $!jf_testFtpPassword;
    }
    method getFtpPath_0() {
        return $!jf_ftpPath;
    }
    method getTestFtpPath_0() {
        return $!jf_testFtpPath;
    }
    method getTimeCreated_0() {
        return $!jf_timeCreated;
    }
    method getLastModified_0() {
        return $!jf_lastModified;
    }
}


JR.register('org::allbinary::business::context::modules::storefronts::BasicStoreFront', org::allbinary::business::context::modules::storefronts::BasicStoreFront);

