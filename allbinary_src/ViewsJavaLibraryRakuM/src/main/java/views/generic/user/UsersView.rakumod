# Generated Code Do Not Modify
# package views.generic.user
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UsersView;

class views::generic::user::UsersView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_userVector is rw = Any;

    submethod TWEAK() { $jci_UsersView or views::generic::user::UsersView.jclinit; }

    method jclinit() {
        return if $jci_UsersView;
        $jci_UsersView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_UsersView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UsersView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_UsersView();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $usersNode = $document.createElement_1(JR.c('org::allbinary::business::user::UsersData').jsget_NAME);
            my $size = $!jf_userVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $userInterface = $!jf_userVector.get_1($index);
                if ((($userInterface).defined)) {
                    my $node = JR.c('org::allbinary::business::user::UserDomNode').new.jinit_UserDomNode_1($userInterface).toXmlNode_1($document);
                    $usersNode.appendChild_1($node);
                } else {
                    $!jf_logUtil.putF_3('UserHelper', self, 'toXmlNode');
                }
            }
            }
            return $usersNode;
            CATCH { default {
                my $jcaughtN73411 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73411, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73411;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN73411);
                }
            } }
        }
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN74124 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74124, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74124;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74124);
                }
            } }
        }
    }
}


JR.register('views::generic::user::UsersView', views::generic::user::UsersView);

