# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
my $jci_TagStrings;
my $jsf_TagStrings__instance = Any;

class tags::TagStrings is java::lang::Object {
    has $.jf_DO_START_TAG is rw = Any;

    submethod TWEAK() { $jci_TagStrings or tags::TagStrings.jclinit; }

    method jclinit() {
        return if $jci_TagStrings;
        $jci_TagStrings = True;
        $jsf_TagStrings__instance = JR.c('tags::TagStrings').new.jinit_TagStrings_0();
    }
    method jsget_instance() is rw { $jci_TagStrings or tags::TagStrings.jclinit; $jsf_TagStrings__instance }

    method initFields_TagStrings() {
        $!jf_DO_START_TAG = 'doStartTag';
        self;
    }

    method jinit_TagStrings_0() {
        self.jinit_Object_0();
        self.initFields_TagStrings();
        self;
    }
    method getInstance_0() {
        $jci_TagStrings or tags::TagStrings.jclinit;
        return $jsf_TagStrings__instance;
    }
}


JR.register('tags::TagStrings', tags::TagStrings);

