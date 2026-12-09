---
layout: post
title:  "OpenMTP を使って Android と接続する"
categories: tech
date: "2027-11-10 17:01:23"
---

Android File Transfer が終了したため、代替として OpenMTP を使用する。

1. OpenMTP をインストールする

```bash
brew install openmtp --cask
```

2. Android デバイスを接続する

OpenMTP を起動し、USB ケーブルで Android デバイスを接続します。デバイス側で「ファイル転送」モードを選択する。

3. ファイルを転送する

OpenMTP の画面上で、Mac 側と Android 側のファイルを確認できます。ドラッグ＆ドロップでファイルを転送する。

以上で、OpenMTP を使った Android とのファイル転送は完了。

かなり簡単なので良いですね。

あとはプレビュー機能とか**移動して削除**とかできるといいですね。

## 参考

<div class="card">
  <a href="https://openmtp.ganeshrvel.com/"></a>
  <div class="card__header">
    <a href="https://openmtp.ganeshrvel.com/">openmtp.ganeshrvel.com</a>
  </div>
  <div class="card__image">
    <img src="https://raw.githubusercontent.com/ganeshrvel/openmtp/master/blobs/images/file-transfer-large.png?ver=3">
  </div>
  <div class="card__title">
    <p>OpenMTP - Advanced Android File Transfer Application for macOS.</p>
  </div>
  <div class="card__description">
    <p>The only official website for OpenMTP. Free, open-source Android File Transfer for macOS. Move files between Mac and Android, Kindle, Garmin, Meta Quest VR and more.</p>
  </div>
</div>


<div class="card">
  <a href="https://internet.watch.impress.co.jp/docs/column/homewifi/2129971.html"></a>
  <div class="card__header">
    <a href="https://internet.watch.impress.co.jp/docs/column/homewifi/2129971.html">internet.watch.impress.co.jp</a>
  </div>
  <div class="card__image">
    <img src="https://internet.watch.impress.co.jp/img/iw/list/2129/971/housewifi2_294-01.jpg">
  </div>
  <div class="card__title">
    <p>Androidの写真と動画をMacにUSBケーブル接続でバックアップする【自宅Wi-Fiの“わからない”をスッキリ！】</p>
  </div>
  <div class="card__description">
    <p>前回からはMacを使ったAndroidのバックアップを実践しており、AirDropを使った方法を実践した。今回はさらに汎用性の高い方法として、USBケーブルを接続して写真と動画を転送する方法を実践する。</p>
  </div>
</div>


