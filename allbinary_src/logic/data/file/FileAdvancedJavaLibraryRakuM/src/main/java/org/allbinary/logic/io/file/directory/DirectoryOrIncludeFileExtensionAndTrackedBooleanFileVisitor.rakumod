# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor;
my $jci_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor;

class org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor is org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor {
    has $.jf_trackedStrings is rw = Any;
    has $.jf_gitProcessHelper is rw = Any;
    has $.jf_includesString is rw = Any;

    submethod TWEAK() { $jci_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor or org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor;
        $jci_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = True;
        org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor.jclinit;
    }

    method initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor() {
        $!jf_trackedStrings = JR.c('org::allbinary::logic::io::file::directory::TrackedStrings').getInstance_0();
        $!jf_gitProcessHelper = JR.c('org::allbinary::java::runtime::process::git::GitProcessHelper').getInstance_0();
        self;
    }
    method jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($filterStringBasicArrayList is copy) {
        self.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList);
        self.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        $!jf_includesString = Any;
        self;
    }
    method jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2($filterStringBasicArrayList is copy, $includesString is copy) {
        self.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList);
        self.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        $!jf_includesString = $includesString;
        self;
    }
    multi method visit_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        if ($file.isDirectory_0()) {
            return True;
        }
        if (((!($!jf_includesString).defined) || ($file.getAbsolutePath_0().indexOf_1($!jf_includesString) >= 0))) {
            return self.org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor::visit_1($file);
        } else {
            return False;
        }
    }
    method visit_2($file is copy, $fileNameString is copy) {
        my $filePath = $file.getPath_0();
        if (self.org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor::visit_2($file, $fileNameString)) {
            if ((!((($filePath.contains_1($!jf_trackedStrings.jf_APPLICATION) || $filePath.contains_1($!jf_trackedStrings.jf_APP)) || $filePath.contains_1($!jf_trackedStrings.jf_HTML_TEMP))))) {
                if ((!(($filePath.contains_1($!jf_trackedStrings.jf_TARGET_PATH_WINDOWS) || $filePath.contains_1($!jf_trackedStrings.jf_TARGET_PATH_UNIX))))) {
                    if ($!jf_gitProcessHelper.isTracked_1($file)) {
                        return True;
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return False;
    }
    method main_1($args is copy) {
        $jci_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor or org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclinit;
        my $commonFileStrings = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0();
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $list.add_1($commonFileStrings.jf_JAVA);
        my $filePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java";
        my $result = JR.c('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor').new.jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($list).visit_1(JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromRawPath_1($filePath));
        JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s($filePath) ~ JR.s(' is Tracked: '))) ~ JR.str($result)));
    }
}


JR.register('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor', org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor);

