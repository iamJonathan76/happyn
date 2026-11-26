import 'package:swipeable_page_route/swipeable_page_route.dart';

/// Route standard de toute l'app.
///
/// Un seul endroit règle le comportement de navigation : transition iOS + retour
/// au balayage PLEIN ÉCRAN (façon Instagram), au lieu du retour bord-seulement de
/// `MaterialPageRoute`. Le geste suit le doigt depuis n'importe où sur l'écran et
/// cède la main aux listes horizontales tant qu'elles ne sont pas à leur début —
/// d'où les carrousels qui continuent de défiler normalement, sans rien désactiver.
///
/// Pourquoi une sous-classe plutôt que l'appel direct : pour n'avoir qu'UN bouton
/// à régler. Toujours pousser avec `AppPageRoute`, jamais `MaterialPageRoute` — un
/// `MaterialPageRoute` isolé redonnerait le retour bord-seulement sur cet écran-là.
class AppPageRoute<T> extends SwipeablePageRoute<T> {
  AppPageRoute({
    required super.builder,
    super.settings,
    super.fullscreenDialog,
    super.maintainState,
  });
}
