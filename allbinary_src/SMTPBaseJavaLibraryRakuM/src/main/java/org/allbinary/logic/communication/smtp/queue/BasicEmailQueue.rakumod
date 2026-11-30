# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::queue::BasicQueue;
need org::allbinary::logic::communication::smtp::queue::EmailQueueInterface;
my $jci_BasicEmailQueue;
my $jsf_BasicEmailQueue__instance = Any;
my $jsf_BasicEmailQueue__basicEmailQueue = Any;

class org::allbinary::logic::communication::smtp::queue::BasicEmailQueue is org::allbinary::logic::util::queue::BasicQueue does org::allbinary::logic::communication::smtp::queue::EmailQueueInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicEmailQueue or org::allbinary::logic::communication::smtp::queue::BasicEmailQueue.jclinit; }

    method jclinit() {
        return if $jci_BasicEmailQueue;
        $jci_BasicEmailQueue = True;
        org::allbinary::logic::util::queue::BasicQueue.jclinit;
        $jsf_BasicEmailQueue__instance = JR.c('org::allbinary::logic::communication::smtp::queue::BasicEmailQueue').new.jinit_BasicEmailQueue_0();
    }
    method jsget_instance() is rw { $jci_BasicEmailQueue or org::allbinary::logic::communication::smtp::queue::BasicEmailQueue.jclinit; $jsf_BasicEmailQueue__instance }
    method jsget_basicEmailQueue() is rw { $jci_BasicEmailQueue or org::allbinary::logic::communication::smtp::queue::BasicEmailQueue.jclinit; $jsf_BasicEmailQueue__basicEmailQueue }

    method initFields_BasicEmailQueue() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicEmailQueue_0() {
        self.jinit_BasicQueue_0();
        self.initFields_BasicEmailQueue();
        self;
    }
    method getInstance_0() {
        $jci_BasicEmailQueue or org::allbinary::logic::communication::smtp::queue::BasicEmailQueue.jclinit;
        if ((!($jsf_BasicEmailQueue__basicEmailQueue).defined)) {
            $jsf_BasicEmailQueue__basicEmailQueue = JR.c('org::allbinary::logic::communication::smtp::queue::BasicEmailQueue').new.jinit_BasicEmailQueue_0();
        }
        return $jsf_BasicEmailQueue__basicEmailQueue;
    }
    method offer_1($emailInterface is copy) {
        self.offer_1($emailInterface);
        self.post_1($emailInterface);
        return True;
    }
    method remove_1($emailInterface is copy) {
        self.remove_1($emailInterface);
    }
    method remove_0() {
        return Any;
    }
    method post_1($emailInterface is copy) {
        if (self.send_1($emailInterface)) {
            self.remove_1($emailInterface);
            self.processAllUnsent_0();
        }
    }
    method processAllUnsent_0() {
        my $size = self.jf_queueVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $emailInterface = self.jf_queueVector.get_1($index);
            if (self.send_1($emailInterface)) {
                self.remove_1($emailInterface);
                self.processAllUnsent_0();
            }
        }
        }
    }
    method send_1($emailInterface is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('Sending: ') ~ JR.s($emailInterface.log_0())), self, 'send');
            }
            JR.c('javax::mail::Transport').send_1($emailInterface.getMimeMessage_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('Email Send Debug: ') ~ JR.s($emailInterface.getDebugInfo_0())), self, 'send');
            }
            return True;
            CATCH { default {
                my $jcaughtN69363 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69363, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69363;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.put_4((JR.s('Failed Email Send Debug: ') ~ JR.s($emailInterface.getDebugInfo_0())), self, 'send', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69363);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::smtp::queue::BasicEmailQueue', org::allbinary::logic::communication::smtp::queue::BasicEmailQueue);

