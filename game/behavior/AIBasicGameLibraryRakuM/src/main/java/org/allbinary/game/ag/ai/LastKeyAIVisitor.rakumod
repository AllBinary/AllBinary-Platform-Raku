# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_LastKeyAIVisitor;

class org::allbinary::game::ag::ai::LastKeyAIVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_logUtil is rw = Any;
    has $.jf_TRUE is rw = Any;

    submethod TWEAK() { $jci_LastKeyAIVisitor or org::allbinary::game::ag::ai::LastKeyAIVisitor.jclinit; }

    method jclinit() {
        return if $jci_LastKeyAIVisitor;
        $jci_LastKeyAIVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_LastKeyAIVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_TRUE = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
        self;
    }
    method jinit_LastKeyAIVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_LastKeyAIVisitor();
        self;
    }
    method visit_1($anyType is copy) {
        {
            my $basicAI = $anyType;
            my $key = $basicAI.getLastKey_0();
            if (($key != JR.i32(-1))) {
                $basicAI.processKeyAI_1($key);
            }
            CATCH { default {
                my $jcaughtN68924 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68924, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68924;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_VISIT, $e);
                } else {
                    JR.throw($jcaughtN68924);
                }
            } }
        }
        return $!jf_TRUE;
    }
}


JR.register('org::allbinary::game::ag::ai::LastKeyAIVisitor', org::allbinary::game::ag::ai::LastKeyAIVisitor);

