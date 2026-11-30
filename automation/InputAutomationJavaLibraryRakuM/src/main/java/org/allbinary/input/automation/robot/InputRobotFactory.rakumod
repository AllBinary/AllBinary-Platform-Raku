# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputRobotFactory;
my $jsf_InputRobotFactory__inputRobotFactory = Any;

class org::allbinary::input::automation::robot::InputRobotFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_helpSetListenerInterface is rw = Any;

    submethod TWEAK() { $jci_InputRobotFactory or org::allbinary::input::automation::robot::InputRobotFactory.jclinit; }

    method jclinit() {
        return if $jci_InputRobotFactory;
        $jci_InputRobotFactory = True;
        $jsf_InputRobotFactory__inputRobotFactory = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').new.jinit_InputRobotFactory_0();
    }
    method jsget_inputRobotFactory() is rw { $jci_InputRobotFactory or org::allbinary::input::automation::robot::InputRobotFactory.jclinit; $jsf_InputRobotFactory__inputRobotFactory }

    method initFields_InputRobotFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method getInstance_0() {
        $jci_InputRobotFactory or org::allbinary::input::automation::robot::InputRobotFactory.jclinit;
        return $jsf_InputRobotFactory__inputRobotFactory;
    }
    method jinit_InputRobotFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputRobotFactory();
        {
            my $graphenv = JR.c('java::awt::GraphicsEnvironment').getLocalGraphicsEnvironment_0();
            my $screens = $graphenv.getScreenDevices_0();
            my $inputRobotInterface = Any;
            {
                my $i = 0;
                loop (; ($i < $screens.elems); JR.inc('INT', $i, 1)) {
                $inputRobotInterface = JR.c('org::allbinary::input::automation::robot::InputRobot').new.jinit_InputRobot_1($screens[$i]);
                $!jf_logUtil.putF_3((JR.s('Adding Robot: ') ~ JR.s($inputRobotInterface.getName_0())), self, 'getRobots');
                self.get_0().put_2($inputRobotInterface.getName_0(), $inputRobotInterface);
            }
            }
            $!jf_logUtil.putF_3((JR.s('Number Of Robots: ') ~ JR.str($!jf_hashtable.size_0())), self, 'getRobots');
            CATCH { default {
                my $jcaughtN70264 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70264, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70264;
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR);
                } else {
                    JR.throw($jcaughtN70264);
                }
            } }
        }
        self;
    }
    method addListener_1($helpSetListenerInterface is copy) {
        $!jf_helpSetListenerInterface = $helpSetListenerInterface;
    }
    method add_1($inputRobotInterface is copy) {
        $!jf_logUtil.putF_3((JR.s('Adding InputRobotInterface: ') ~ JR.s($inputRobotInterface.getName_0())), self, 'add');
        self.get_0().put_2($inputRobotInterface.getName_0(), $inputRobotInterface);
        my $helpSet = $inputRobotInterface.getHelpSet_0();
        if ((($!jf_helpSetListenerInterface).defined)) {
            if ((($helpSet).defined)) {
                if ((!JR.c('org::allbinary::logic::java::help::JavaHelpSetNotifier').isNotified_1($helpSet))) {
                    my $helpSetEvent = JR.c('javax::help::event::HelpSetEvent').new.jinit_HelpSetEvent_3(self, $helpSet, JR.c('javax::help::event::HelpSetEvent').jsget_HELPSET_ADDED);
                    $!jf_helpSetListenerInterface.helpSetAdded_1($helpSetEvent);
                }
            } else {
                $!jf_logUtil.putF_3((JR.s('Null HelpSet For: ') ~ JR.s($inputRobotInterface.getName_0())), self, 'add');
            }
        } else {
            $!jf_logUtil.putF_3('No HelpSet Listener', self, 'add');
        }
    }
    method loadLibraries_0() {
        my $set = self.get_0().keySet_0();
        $!jf_logUtil.putF_3('Loading Libraries', self, 'loadLibraries');
        my $nameArray = $set.toArray_0();
        my $size = $nameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $inputRobotInterface = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_1($nameArray[$index]);
            JR.c('org::allbinary::input::automation::robot::InputRobotFactory').loadLibrary_1($inputRobotInterface);
        }
        }
    }
    method loadLibraries_1($collection is copy) {
        $jci_InputRobotFactory or org::allbinary::input::automation::robot::InputRobotFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $logUtil.putF_3('Loading Libraries', 'InputRobotFactory', 'loadLibraries');
        my $iterator = $collection.iterator_0();
        while ($iterator.hasNext_0()) {
            JR.c('org::allbinary::input::automation::robot::InputRobotFactory').loadLibrary_1($iterator.next_0());
        }
    }
    method loadLibrary_1($inputRobotInterface is copy) {
        $jci_InputRobotFactory or org::allbinary::input::automation::robot::InputRobotFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        if (JR.c('org::allbinary::logic::java::anyType::InterfaceUtil').isImplemented_2(JR.classOf('org::allbinary::logic::system::loader::SecuredNativeLibraryInterface'), $inputRobotInterface)) {
            $logUtil.putF_3((JR.s('Loading Library: ') ~ JR.s($inputRobotInterface.getName_0())), 'InputRobotFactory', 'loadLibraries');
            my $securedNativeLibraryInterface = $inputRobotInterface;
            $securedNativeLibraryInterface.load_0();
        }
    }
    method unloadLibraries_0() {
        $!jf_logUtil.putF_3('Unloading Libraries', self, 'unloadLibraries');
        my $set = self.get_0().keySet_0();
        my $inputRobotInterface = Any;
        my $inputRobotArray = $set.toArray_0();
        my $size = $inputRobotArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $inputRobotInterface = self.get_1($inputRobotArray[$index]);
            if (JR.c('org::allbinary::logic::java::anyType::InterfaceUtil').isImplemented_2(JR.classOf('org::allbinary::logic::system::loader::SecuredNativeLibraryInterface'), $inputRobotInterface)) {
                $!jf_logUtil.putF_3((JR.s('Unloading Library: ') ~ JR.s($inputRobotInterface.getName_0())), self, 'unloadLibraries');
                my $securedNativeLibraryInterface = $inputRobotInterface;
                $securedNativeLibraryInterface.unload_0();
            }
        }
        }
    }
    method get_0() {
        return $!jf_hashtable;
    }
    method get_1($name is copy) {
        $!jf_logUtil.putF_3((JR.s('Getting Robot: ') ~ JR.s($name)), self, 'getRobots');
        return $!jf_hashtable.get_1($name);
    }
}


JR.register('org::allbinary::input::automation::robot::InputRobotFactory', org::allbinary::input::automation::robot::InputRobotFactory);

