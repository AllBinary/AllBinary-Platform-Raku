# Generated Code Do Not Modify
# package org.allbinary.content
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommandUriAction;
my $jsf_CommandUriAction__instance = Any;

class org::allbinary::content::CommandUriAction is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_CommandUriAction or org::allbinary::content::CommandUriAction.jclinit; }

    method jclinit() {
        return if $jci_CommandUriAction;
        $jci_CommandUriAction = True;
        $jsf_CommandUriAction__instance = JR.c('org::allbinary::content::CommandUriAction').new.jinit_CommandUriAction_0();
    }
    method jsget_instance() is rw { $jci_CommandUriAction or org::allbinary::content::CommandUriAction.jclinit; $jsf_CommandUriAction__instance }

    method initFields_CommandUriAction() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }

    method jinit_CommandUriAction_0() {
        self.jinit_Object_0();
        self.initFields_CommandUriAction();
        self;
    }
    method getInstance_0() {
        $jci_CommandUriAction or org::allbinary::content::CommandUriAction.jclinit;
        return $jsf_CommandUriAction__instance;
    }
    method add_2($command is copy, $url is copy) {
        $!jf_hashtable.put_2($command, $url);
    }
    method process_1($command is copy) {
        {
            my $intent = self.getIntent_1($command);
            JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0().startActivity_1($intent);
            CATCH { default {
                my $jcaughtN71572 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71572, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71572;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN71572);
                }
            } }
        }
    }
    method getIntent_1($command is copy) {
        my $url = $!jf_hashtable.get_1($command);
        my $uri = JR.c('android::net::Uri').parse_1($url);
        my $intent = JR.c('android::content::Intent').new.jinit_Intent_2(JR.c('android::content::Intent').jsget_ACTION_VIEW, $uri);
        return $intent;
    }
}


JR.register('org::allbinary::content::CommandUriAction', org::allbinary::content::CommandUriAction);

