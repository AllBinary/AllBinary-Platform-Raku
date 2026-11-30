# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_PartnerIdentifierFileUtil;
my $jsf_PartnerIdentifierFileUtil__instance = Any;

class org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_FILE_NAME is rw = Any;

    submethod TWEAK() { $jci_PartnerIdentifierFileUtil or org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil.jclinit; }

    method jclinit() {
        return if $jci_PartnerIdentifierFileUtil;
        $jci_PartnerIdentifierFileUtil = True;
        $jsf_PartnerIdentifierFileUtil__instance = JR.c('org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil').new.jinit_PartnerIdentifierFileUtil_0();
    }
    method jsget_instance() is rw { $jci_PartnerIdentifierFileUtil or org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil.jclinit; $jsf_PartnerIdentifierFileUtil__instance }

    method initFields_PartnerIdentifierFileUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_FILE_NAME = 'partner.txt';
        self;
    }

    method jinit_PartnerIdentifierFileUtil_0() {
        self.jinit_Object_0();
        self.initFields_PartnerIdentifierFileUtil();
        self;
    }
    method getInstance_0() {
        $jci_PartnerIdentifierFileUtil or org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil.jclinit;
        return $jsf_PartnerIdentifierFileUtil__instance;
    }
    method get_0() {
        {
            my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
            my $partnerString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            return $partnerString;
            CATCH { default {
                my $jcaughtN68544 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68544, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68544;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET, $e);
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING;
                } else {
                    JR.throw($jcaughtN68544);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil', org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil);

