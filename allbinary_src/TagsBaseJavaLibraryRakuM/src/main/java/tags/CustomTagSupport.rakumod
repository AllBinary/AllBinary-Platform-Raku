# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need javax::servlet::jsp::tagext::TagSupport;
my $jci_CustomTagSupport;

class tags::CustomTagSupport is javax::servlet::jsp::tagext::TagSupport {
    has $.jf_commonStrings is rw = Any;
    has $.jf_tagStrings is rw = Any;

    submethod TWEAK() { $jci_CustomTagSupport or tags::CustomTagSupport.jclinit; }

    method jclinit() {
        return if $jci_CustomTagSupport;
        $jci_CustomTagSupport = True;
        javax::servlet::jsp::tagext::TagSupport.jclinit;
    }

    method initFields_CustomTagSupport() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_tagStrings = JR.c('tags::TagStrings').getInstance_0();
        self;
    }

    method jinit_CustomTagSupport_0() {
        self.jinit_TagSupport_0();
        self.initFields_CustomTagSupport();
        self;
    }
}


JR.register('tags::CustomTagSupport', tags::CustomTagSupport);

