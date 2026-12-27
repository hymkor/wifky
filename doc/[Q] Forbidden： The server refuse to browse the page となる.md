## [Q] Forbidden： The server refuse to browse the page となる

<!-- source: b515d50264f6272696464656e6a30245865602375627675627022756665737560247f6022627f6773756024786560207167656024a8c4aac4abe -->
<!-- timestamp: 2025-03-19 15:26:59 -->
SAKURA Internet などで運用していると、ページによっては更新時に

```
Forbidden

The server refuse to browse the page.
The URL or value may not be correct. Please confirm the value.

TIME: 1742361245.919654 (2025-03-19 14:14:05 (+0900))
METHOD: POST
PATH_QUERY: /index.cgi
```

というエラーになる場合があります（すべてのページで起きるわけではない）

この場合、Webアプリケーションファイアウォール(WAF、JP-Secureの「SiteGuard」という製品）が通信データを不正データと誤認識しているようなので

  「さくらのレンタルサーバ」<br />
→「セキュリティ」<br />
→「WAF設定ドメイン」

より、WAF を一時的に無効にすれば回避できます。

誤認識となる理由は不明ですが、文字コードを EUC-JP としていることが関係しているかもしれません（UTF8 にすると解消されるかは未検証です）
<!-- timestamp: 2025-03-19 14:22:43 -->
<!-- comment(0):begin -->
<!-- comment not found -->
<!-- comment:end -->


<!-- ((on_nikky prevday)) --> | <!-- ((on_nikky nextday)) -->