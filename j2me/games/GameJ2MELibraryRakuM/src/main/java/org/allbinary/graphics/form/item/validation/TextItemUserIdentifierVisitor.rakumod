# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_TextItemUserIdentifierVisitor;

class org::allbinary::graphics::form::item::validation::TextItemUserIdentifierVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TextItemUserIdentifierVisitor or org::allbinary::graphics::form::item::validation::TextItemUserIdentifierVisitor.jclinit; }

    method jclinit() {
        return if $jci_TextItemUserIdentifierVisitor;
        $jci_TextItemUserIdentifierVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_TextItemUserIdentifierVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TextItemUserIdentifierVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_TextItemUserIdentifierVisitor();
        self;
    }
    method visit_1($anyType is copy) {
        my $value = $anyType;
        if (($value.length_0() < 2)) {
            my $charValue = $value.charAt_1(0);
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if ($stringValidationUtil.isNumber_1($value)) {
                return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
            } elsif (self.isLetter_1($charValue)) {
                return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
            } else {
                {
                    JR.c('org::allbinary::game::input::TextNotificationUtil').getInstance_0().fireError_1('Only Letters & Numbers Allowed');
                    CATCH { default {
                        my $jcaughtN68716 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN68716, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN68716;
                    my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                    $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_VISIT, $e);
                        } else {
                            JR.throw($jcaughtN68716);
                        }
                    } }
                }
                return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
            }
        } else {
            return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
        }
    }
    method isLetter_1($charValue is copy) {
        my $value = $charValue;
        return (((($value > 64) && ($value < 91))) || ((($value > 96) && ($value < 123))));
    }
}


JR.register('org::allbinary::graphics::form::item::validation::TextItemUserIdentifierVisitor', org::allbinary::graphics::form::item::validation::TextItemUserIdentifierVisitor);

