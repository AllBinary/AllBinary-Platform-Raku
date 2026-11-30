# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
my $jci_SubDirectory;
my $jsf_SubDirectory__instance = Any;

class org::allbinary::logic::io::file::directory::SubDirectory is java::lang::Object {
    has $.jf_directory is rw = Any;

    submethod TWEAK() { $jci_SubDirectory or org::allbinary::logic::io::file::directory::SubDirectory.jclinit; }

    method jclinit() {
        return if $jci_SubDirectory;
        $jci_SubDirectory = True;
        $jsf_SubDirectory__instance = JR.c('org::allbinary::logic::io::file::directory::SubDirectory').new.jinit_SubDirectory_0();
    }
    method jsget_instance() is rw { $jci_SubDirectory or org::allbinary::logic::io::file::directory::SubDirectory.jclinit; $jsf_SubDirectory__instance }

    method initFields_SubDirectory() {
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_SubDirectory or org::allbinary::logic::io::file::directory::SubDirectory.jclinit;
        return $jsf_SubDirectory__instance;
    }
    method jinit_SubDirectory_0() {
        self.jinit_Object_0();
        self.initFields_SubDirectory();
        self;
    }
    multi method search_2($fileFilter is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::FileFilter')) }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return $!jf_directory.search_3($fileFilter, $file, True);
    }
    method search_1($file is copy) {
        return $!jf_directory.search_2($file, True);
    }
    multi method search_2($searchValue is copy where { !.defined || $_ ~~ Str }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return $!jf_directory.search_3($searchValue, $file, True);
    }
    multi method search_2(Int $level is copy, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return $!jf_directory.search_3($level, $file, True);
    }
    method toString_1($files is copy) {
        $jci_SubDirectory or org::allbinary::logic::io::file::directory::SubDirectory.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $NEW_LINE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE;
        my $size = $files.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $file = $files.get_1($index);
            $stringBuffer.append_1($file.getPath_0());
            $stringBuffer.append_1($NEW_LINE);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::io::file::directory::SubDirectory', org::allbinary::logic::io::file::directory::SubDirectory);

