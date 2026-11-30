# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlayerQueue;
my $jsf_PlayerQueue__TOTAL = 'Sounds In Queue: ';

class org::allbinary::media::audio::PlayerQueue is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_max is rw = 0;

    submethod TWEAK() { $jci_PlayerQueue or org::allbinary::media::audio::PlayerQueue.jclinit; }

    method jclinit() {
        return if $jci_PlayerQueue;
        $jci_PlayerQueue = True;
    }
    method jsget_TOTAL() is rw { $jci_PlayerQueue or org::allbinary::media::audio::PlayerQueue.jclinit; $jsf_PlayerQueue__TOTAL }

    method initFields_PlayerQueue() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_PlayerQueue_1($max is copy) {
        self.jinit_Object_0();
        self.initFields_PlayerQueue();
        $!jf_max = $max;
        self;
    }
    method add_1($sound is copy) {
        {
            if ((!$!jf_list.contains_1($sound))) {
                $!jf_list.add_1($sound);
            }
            CATCH { default {
                my $jcaughtN67767 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67767, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67767;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD);
                } else {
                    JR.throw($jcaughtN67767);
                }
            } }
        }
    }
    method process_0() {
        my $sound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
        {
            my $played = False;
            if (($!jf_list.size_0() > 0)) {
                $sound = $!jf_list.removeAt_1(0);
                if ((($sound).defined)) {
                    $sound.getPlayerP_0().start_0();
                }
                while (($!jf_list.size_0() > $!jf_max)) {
                    $!jf_list.removeAt_1(0);
                }
                $played = True;
            }
            return $played;
            CATCH { default {
                my $jcaughtN68045 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68045, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68045;
            my $resource = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if ((($sound).defined)) {
                $resource = $sound.getResource_0();
            }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_EXCEPTION_LABEL).append_1($resource).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
            return False;
                } else {
                    JR.throw($jcaughtN68045);
                }
            } }
        }
    }
    method clear_0() {
        $!jf_list.clear_0();
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($jsf_PlayerQueue__TOTAL).appendint_1($!jf_list.size_0()).toString_0();
    }
}


JR.register('org::allbinary::media::audio::PlayerQueue', org::allbinary::media::audio::PlayerQueue);

