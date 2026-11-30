# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.filter
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicFileFilterUtil;

class org::allbinary::logic::io::file::filter::BasicFileFilterUtil is java::lang::Object {

    submethod TWEAK() { $jci_BasicFileFilterUtil or org::allbinary::logic::io::file::filter::BasicFileFilterUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicFileFilterUtil;
        $jci_BasicFileFilterUtil = True;
    }

    method initFields_BasicFileFilterUtil() {
        self;
    }
    method jinit_BasicFileFilterUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicFileFilterUtil();
        self;
    }
    method getInstance_1($extension is copy) {
        $jci_BasicFileFilterUtil or org::allbinary::logic::io::file::filter::BasicFileFilterUtil.jclinit;
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($extension);
        my $includeFileExtensionsBooleanFileVisitor = JR.c('org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor').new.jinit_IncludeFileExtensionsBooleanFileVisitor_1($vector);
        return JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1($includeFileExtensionsBooleanFileVisitor);
    }
}


JR.register('org::allbinary::logic::io::file::filter::BasicFileFilterUtil', org::allbinary::logic::io::file::filter::BasicFileFilterUtil);

