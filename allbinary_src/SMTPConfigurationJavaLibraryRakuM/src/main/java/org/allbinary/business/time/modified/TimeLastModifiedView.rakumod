# Generated Code Do Not Modify
# package org.allbinary.business.time.modified
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TimeLastModifiedView;

class org::allbinary::business::time::modified::TimeLastModifiedView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_timeLastModified is rw = Any;

    submethod TWEAK() { $jci_TimeLastModifiedView or org::allbinary::business::time::modified::TimeLastModifiedView.jclinit; }

    method jclinit() {
        return if $jci_TimeLastModifiedView;
        $jci_TimeLastModifiedView = True;
    }

    method initFields_TimeLastModifiedView() {
        self;
    }
    multi method jinit_TimeLastModifiedView_1($timeLastModified is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::time::modified::TimeLastModified')) }) {
        self.jinit_Object_0();
        self.initFields_TimeLastModifiedView();
        self.setTimeLastModified_1($timeLastModified);
        self;
    }
    multi method jinit_TimeLastModifiedView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_TimeLastModifiedView();
        self.setTimeLastModified_1(JR.c('org::allbinary::business::time::modified::TimeLastModified').new.jinit_TimeLastModified_1(JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node)));
        self;
    }
    method toXmlNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED, self.getTimeLastModified_0().toString_0());
    }
    method getTimeLastModified_0() {
        return $!jf_timeLastModified;
    }
    method setTimeLastModified_1($timeLastModified is copy) {
        $!jf_timeLastModified = $timeLastModified;
    }
}


JR.register('org::allbinary::business::time::modified::TimeLastModifiedView', org::allbinary::business::time::modified::TimeLastModifiedView);

