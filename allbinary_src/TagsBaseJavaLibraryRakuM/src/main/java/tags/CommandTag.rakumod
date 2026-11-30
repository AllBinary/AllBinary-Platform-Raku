# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_CommandTag;

class tags::CommandTag is tags::CustomTagSupport {
    has $.jf_tagStrings is rw = Any;
    has $.jf_command is rw = Any;

    submethod TWEAK() { $jci_CommandTag or tags::CommandTag.jclinit; }

    method jclinit() {
        return if $jci_CommandTag;
        $jci_CommandTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_CommandTag() {
        $!jf_tagStrings = JR.c('tags::TagStrings').getInstance_0();
        self;
    }
    method jinit_CommandTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_CommandTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method getCommand_0() {
        return $!jf_command;
    }
}


JR.register('tags::CommandTag', tags::CommandTag);

