# Generated Code Do Not Modify
# package org.allbinary.input.automation.osgi
use v6.d;
need JR;
need java::lang::Object;
my $jci_DesktopBundle;
my $jsf_DesktopBundle__DESKTOP_SYMBOLIC_NAME = 'org.knopflerfish.bundle.desktop';

class org::allbinary::input::automation::osgi::DesktopBundle is java::lang::Object {
    has $.jf_bundle is rw = Any;

    submethod TWEAK() { $jci_DesktopBundle or org::allbinary::input::automation::osgi::DesktopBundle.jclinit; }

    method jclinit() {
        return if $jci_DesktopBundle;
        $jci_DesktopBundle = True;
    }
    method jsget_DESKTOP_SYMBOLIC_NAME() is rw { $jci_DesktopBundle or org::allbinary::input::automation::osgi::DesktopBundle.jclinit; $jsf_DesktopBundle__DESKTOP_SYMBOLIC_NAME }

    method initFields_DesktopBundle() {
        self;
    }
    method jinit_DesktopBundle_0() {
        self.jinit_Object_0();
        self.initFields_DesktopBundle();
        my $bundleContext = JR.c('bundle::input::automation::InputAutomationBundleActivator').getBundleContext_0();
        if ((($bundleContext).defined)) {
            my $bundleArray = $bundleContext.getBundles_0();
            {
                my $index = 0;
                loop (; ($index < $bundleArray.elems); JR.inc('INT', $index, 1)) {
                my $bundle = $bundleArray[$index];
                my $symbolicName = $bundle.getSymbolicName_0();
                if (($symbolicName.compareTo_1($jsf_DesktopBundle__DESKTOP_SYMBOLIC_NAME) == 0)) {
                    $!jf_bundle = $bundle;
                }
            }
            }
        } else {
            my $textJDialog = JR.c('org::allbinary::gui::dialog::BasicTextJDialog').new.jinit_BasicTextJDialog_1('BundlContext is Null');
            $textJDialog.setVisible_1(True);
        }
        self;
    }
    method start_0() {
        $!jf_bundle.start_0();
    }
}


JR.register('org::allbinary::input::automation::osgi::DesktopBundle', org::allbinary::input::automation::osgi::DesktopBundle);

