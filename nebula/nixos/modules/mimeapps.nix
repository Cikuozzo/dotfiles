{ ... }:

{
  environment.etc."xdg/mimeapps.list".text = ''
    [Default Applications]
    inode/directory=thunar.desktop
    application/pdf=firefox.desktop
    text/html=firefox.desktop
    x-scheme-handler/http=firefox.desktop
    x-scheme-handler/https=firefox.desktop
    image/jpeg=org.gnome.Loupe.desktop
    image/png=org.gnome.Loupe.desktop
    image/gif=org.gnome.Loupe.desktop
    image/webp=org.gnome.feh.desktop
    image/bmp=org.gnome.feh.desktop
    image/tiff=org.gnome.feh.desktop
    image/svg+xml=org.gnome.feh.desktop
    image/avif=org.gnome.feh.desktop
    image/heic=org.gnome.feh.desktop
    video/mp4=mpv.desktop
    video/x-matroska=mpv.desktop
    video/webm=mpv.desktop
    video/x-msvideo=mpv.desktop
    video/quicktime=mpv.desktop
    video/mpeg=mpv.desktop
    audio/mpeg=mpv.desktop
    audio/flac=mpv.desktop
    audio/ogg=mpv.desktop
    audio/mp4=mpv.desktop
    audio/x-wav=mpv.desktop
   application/zip=xarchiver.desktop
    application/x-tar=xarchiver.desktop
    application/gzip=xarchiver.desktop
    application/x-gzip=xarchiver.desktop
    application/x-bzip2=xarchiver.desktop
    application/x-xz=xarchiver.desktop
    application/x-zstd=xarchiver.desktop
    application/x-compressed-tar=xarchiver.desktop
    application/x-bzip-compressed-tar=xarchiver.desktop
    application/x-xz-compressed-tar=xarchiver.desktop
    application/x-7z-compressed=xarchiver.desktop
    application/vnd.rar=xarchiver.desktop
    application/x-rar=xarchiver.desktop
  '';
}
