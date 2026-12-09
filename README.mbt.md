# webview

MoonBit bindings for [webview](https://github.com/webview/webview) — build
cross-platform desktop apps with HTML, CSS, and JavaScript, driven from MoonBit.
Backed by WebView2 on Windows, WKWebView on macOS, and WebKitGTK on Linux.

![moonbit webview demo](https://dl.deno.js.cn/moonbit-webview.png)

## Install

```shell
moon add justjavac/webview
```

## Example

```moonbit nocheck
fn main {
  let webview = @webview.Webview::new(debug=1)
  webview.set_title("Hello")
  webview.set_size(800, 600, @webview.SizeHint::None)
  webview.set_html(
    "<html><body><h1>Hello, MoonBit!</h1></body></html>",
  )
  webview.run()
}
```

Call MoonBit from JavaScript through a binding:

```moonbit nocheck
webview.bind("greet", fn(id, args) {
  let id = @ffi.from_cstr(id) // callback id, echoed back to JS
  let args = @ffi.from_cstr(args) // JSON array of the JS arguments
  ignore(args)
  webview.response(id, 0, "{\"ok\":true}")
})
webview.eval("window.greet('MoonBit')")
```

## Links

- Full documentation and configuration: [README.md](README.md)
- Runnable examples: [examples/](examples)
- Plugins (JS-callable host APIs): [plugins/](plugins)

MIT License.
