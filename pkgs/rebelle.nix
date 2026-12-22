{
  appimageTools,
  self,
}:
appimageTools.wrapType2 (finalAttrs: {
  pname = "rebelle";
  version = "8.5.1";
  src = "${self.inputs.rebelle}/Rebelle_v${finalAttrs.version}_Linux.AppImage";

  extraInstallCommands = ''
    install -m 444 -D ${finalAttrs.contents}/com.escapemotions.rebelle.desktop $out/share/applications/com.escapemotions.rebelle.desktop
    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/apps/com.escapemotions.rebelle.png \
      $out/share/icons/hicolor/256x256/apps/com.escapemotions.rebelle.png
    substituteInPlace $out/share/applications/com.escapemotions.rebelle.desktop \
      --replace-fail 'Exec=com.escapemotions.rebelle' 'Exec=rebelle'
  '';
})
