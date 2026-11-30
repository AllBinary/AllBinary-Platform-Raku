# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_FtpConfigurationView;

class org::allbinary::logic::communication::ftp::configuration::FtpConfigurationView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_ftpConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_FtpConfigurationView or org::allbinary::logic::communication::ftp::configuration::FtpConfigurationView.jclinit; }

    method jclinit() {
        return if $jci_FtpConfigurationView;
        $jci_FtpConfigurationView = True;
    }

    method initFields_FtpConfigurationView() {
        self;
    }
    multi method jinit_FtpConfigurationView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_FtpConfigurationView();
        self.setFtpConfigurationInterface_1(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfiguration').new.jinit_FtpConfiguration_0());
        my $chileNodeList = $node.getChildNodes_0();
        my $server = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_SERVER, $chileNodeList);
        self.getFtpConfigurationInterface_0().setServer_1($server);
        my $userName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_USERNAME, $chileNodeList);
        self.getFtpConfigurationInterface_0().setUserName_1($userName);
        my $password = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_PASSWORD, $chileNodeList);
        self.getFtpConfigurationInterface_0().setPassword_1($password);
        my $path = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_2(JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_PATH, $chileNodeList);
        self.getFtpConfigurationInterface_0().setPath_1($path);
        self;
    }
    multi method jinit_FtpConfigurationView_1($ftpConfigurationInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationInterface')) }) {
        self.jinit_Object_0();
        self.initFields_FtpConfigurationView();
        self.setFtpConfigurationInterface_1($ftpConfigurationInterface);
        self;
    }
    method toXmlNode_1($document is copy) {
        my $ftpConfigurationMapping = JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping').new.jinit_FtpConfigurationMapping_1(self.getFtpConfigurationInterface_0());
        my $hashMap = $ftpConfigurationMapping.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData').jsget_NAME, $hashMap);
        return $node;
    }
    method getFtpConfigurationInterface_0() {
        return $!jf_ftpConfigurationInterface;
    }
    method setFtpConfigurationInterface_1($ftpConfigurationInterface is copy) {
        $!jf_ftpConfigurationInterface = $ftpConfigurationInterface;
    }
}


JR.register('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationView', org::allbinary::logic::communication::ftp::configuration::FtpConfigurationView);

