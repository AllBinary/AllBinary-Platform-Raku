# Generated Code Do Not Modify
# package org.allbinary.business.time.created
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TimeCreatedView;

class org::allbinary::business::time::created::TimeCreatedView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_timeCreated is rw = Any;

    submethod TWEAK() { $jci_TimeCreatedView or org::allbinary::business::time::created::TimeCreatedView.jclinit; }

    method jclinit() {
        return if $jci_TimeCreatedView;
        $jci_TimeCreatedView = True;
    }

    method initFields_TimeCreatedView() {
        self;
    }
    multi method jinit_TimeCreatedView_1($timeCreated is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::time::created::TimeCreated')) }) {
        self.jinit_Object_0();
        self.initFields_TimeCreatedView();
        self.setTimeCreated_1($timeCreated);
        self;
    }
    multi method jinit_TimeCreatedView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_TimeCreatedView();
        self.setTimeCreated_1(JR.c('org::allbinary::business::time::created::TimeCreated').new.jinit_TimeCreated_1(JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node)));
        self;
    }
    method toXmlNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED, self.getTimeCreated_0().toString_0());
    }
    method getTimeCreated_0() {
        return $!jf_timeCreated;
    }
    method setTimeCreated_1($timeCreated is copy) {
        $!jf_timeCreated = $timeCreated;
    }
}


JR.register('org::allbinary::business::time::created::TimeCreatedView', org::allbinary::business::time::created::TimeCreatedView);

