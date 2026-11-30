# Generated Code Do Not Modify
# package views.generic.address
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StatesView;

class views::generic::address::StatesView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_StatesView or views::generic::address::StatesView.jclinit; }

    method jclinit() {
        return if $jci_StatesView;
        $jci_StatesView = True;
    }

    method initFields_StatesView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_StatesView_0() {
        self.jinit_Object_0();
        self.initFields_StatesView();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATES);
            my $statesFile = (JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_LINEDATAPATH))) ~ JR.s('states.txt'));
            my $lineReader = JR.c('org::allbinary::logic::io::LineReader').new.jinit_LineReader_1($statesFile);
            while ($lineReader.hasNext_0()) {
                my $option = $lineReader.next_0();
                $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE, $option));
            }
            return $node;
            CATCH { default {
                my $jcaughtN70178 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70178, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70178;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70178);
                }
            } }
        }
    }
}


JR.register('views::generic::address::StatesView', views::generic::address::StatesView);

