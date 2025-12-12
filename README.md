# Sistem Mühendisi Blog Sitesi (Hugo + PaperMod)

Kurulum ve yayınlama adımları:

## Geliştirme
- Hugo Extended binary `hugo-bin/hugo.exe` ile kuruludur; dilerseniz sisteminizdeki `hugo`yu da kullanabilirsiniz.
- Yerel sunucu: `.\hugo-bin\hugo.exe server -D`
- İçerik üretimi: `.\hugo-bin\hugo.exe new posts/yeni-yazi.md`

## Yapılandırma
- Site ayarları: `hugo.toml` (başlık: “Sistem Mühendisi Notları”, PaperMod params içerir)
- Menü: `[[menu.main]]` blokları `hugo.toml` içinde.
- Tema: PaperMod (`themes/PaperMod` git submodule).

## Dağıtım (GitHub Pages - gh-pages)
1) `git remote add origin https://github.com/<kullanici>/<repo>.git`
2) İlk kez: `git push -u origin main`
3) Windows: `.\deploy.ps1`
   macOS/Linux: `./deploy.sh`
   (gh-pages worktree oluşturur, Hugo build alır, commit + push yapar)
4) GitHub Pages ayarlarında Source olarak `gh-pages` branşını seçin.

