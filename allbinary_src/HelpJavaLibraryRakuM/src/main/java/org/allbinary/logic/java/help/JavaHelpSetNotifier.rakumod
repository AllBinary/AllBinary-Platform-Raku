# Generated Code Do Not Modify
# package org.allbinary.logic.java.help
use v6.d;
need JR;
need java::lang::Object;
my $jci_JavaHelpSetNotifier;
my $jsf_JavaHelpSetNotifier__vector = Any;

class org::allbinary::logic::java::help::JavaHelpSetNotifier is java::lang::Object {

    submethod TWEAK() { $jci_JavaHelpSetNotifier or org::allbinary::logic::java::help::JavaHelpSetNotifier.jclinit; }

    method jclinit() {
        return if $jci_JavaHelpSetNotifier;
        $jci_JavaHelpSetNotifier = True;
        $jsf_JavaHelpSetNotifier__vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_vector() is rw { $jci_JavaHelpSetNotifier or org::allbinary::logic::java::help::JavaHelpSetNotifier.jclinit; $jsf_JavaHelpSetNotifier__vector }

    method initFields_JavaHelpSetNotifier() {
        self;
    }
    method jinit_JavaHelpSetNotifier_0() {
        self.jinit_Object_0();
        self.initFields_JavaHelpSetNotifier();
        self;
    }
    method get_0() {
        $jci_JavaHelpSetNotifier or org::allbinary::logic::java::help::JavaHelpSetNotifier.jclinit;
        return $jsf_JavaHelpSetNotifier__vector;
    }
    method isNotified_1($helpSet is copy) {
        $jci_JavaHelpSetNotifier or org::allbinary::logic::java::help::JavaHelpSetNotifier.jclinit;
        my $isNotified = False;
        my $url = $helpSet.getHelpSetURL_0();
        my $size = $jsf_JavaHelpSetNotifier__vector.size_0();
        my $urlArray = $jsf_JavaHelpSetNotifier__vector.toArray_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $nextURL = $urlArray[$i];
            if (($url.toString_0().compareTo_1($nextURL.toString_0()) == 0)) {
                $isNotified = True;
            }
        }
        }
        $jsf_JavaHelpSetNotifier__vector.add_1($url);
        return $isNotified;
    }
}


JR.register('org::allbinary::logic::java::help::JavaHelpSetNotifier', org::allbinary::logic::java::help::JavaHelpSetNotifier);

