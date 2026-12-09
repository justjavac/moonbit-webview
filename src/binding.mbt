/// This module provides the FFI (Foreign Function Interface) for the webview library.
/// It allows the main application to call functions defined in the webview library.
/// 
/// see: https://github.com/webview/webview/blob/f1a9d6b6fb8bcc2e266057224887a3d628f30f90/webview.i

///|
/// typedef void *webview_t;
#external
pub type Webview_t

///|
/// Opaque C string pointer received from the native webview callback.
#external
pub type CStr

///|
/// Opaque binding handle returned by the native webview wrapper.
#external
pub type BindingHandle

///|
/// extern webview_t webview_create(int debug, void *window);
pub extern "C" fn webview_create(debug : Int32, window : Int64) -> Webview_t = "webview_create"

///|
/// extern void webview_destroy(webview_t w);
pub extern "C" fn webview_destroy(webview : Webview_t) -> Int32 = "webview_destroy"

///|
/// extern void webview_run(webview_t w);
pub extern "C" fn webview_run(webview : Webview_t) -> Int32 = "webview_run"

///|
/// extern void webview_terminate(webview_t w);
pub extern "C" fn webview_terminate(webview : Webview_t) -> Int32 = "webview_terminate"

///|
/// extern void webview_dispatch(webview_t w, void (*fn)(webview_t w, void *arg), void *arg);
pub extern "C" fn webview_dispatch(
  webview : Webview_t,
  call_closure : FuncRef[(Webview_t, (Webview_t) -> Unit) -> Unit],
  closure : () -> Unit,
) -> Int32 = "webview_dispatch"

///|
/// extern void *webview_get_window(webview_t w);
pub extern "C" fn webview_get_window(webview : Webview_t) -> Int64 = "webview_get_window"

///|
/// Returns a stable integer identity for the native webview handle.
extern "C" fn webview_identity(webview : Webview_t) -> Int64 = "moonbit_webview_identity"

///|
/// extern void *webview_get_native_handle(webview_t w, webview_native_handle_kind_t kind);
pub extern "C" fn webview_get_native_handle(
  webview : Webview_t,
  kind : NativeHandleKind,
) -> Int64 = "webview_get_native_handle"

///|
/// extern void webview_set_title(webview_t w, const char *title);
#borrow(title)
pub extern "C" fn webview_set_title(
  webview : Webview_t,
  title : Bytes,
) -> Int32 = "webview_set_title"

///|
/// extern void webview_set_size(webview_t w, int width, int height, webview_hint_t hints);
pub extern "C" fn webview_set_size(
  webview : Webview_t,
  width : Int32,
  height : Int32,
  hint : SizeHint,
) -> Int32 = "webview_set_size"

///|
/// extern void webview_navigate(webview_t w, const char *url);
#borrow(url)
pub extern "C" fn webview_navigate(webview : Webview_t, url : Bytes) -> Int32 = "webview_navigate"

///|
/// extern void webview_set_html(webview_t w, const char *html);
#borrow(html)
pub extern "C" fn webview_set_html(webview : Webview_t, html : Bytes) -> Int32 = "webview_set_html"

///|
/// extern void webview_init(webview_t w, const char *js);
#borrow(js)
pub extern "C" fn webview_init(webview : Webview_t, js : Bytes) -> Int32 = "webview_init"

///|
/// extern void webview_eval(webview_t w, const char *js);
#borrow(js)
pub extern "C" fn webview_eval(webview : Webview_t, js : Bytes) -> Int32 = "webview_eval"

///|
/// Wrapper around `webview_bind` that stores the owned MoonBit closure inside
/// an opaque native binding record and returns that record as a handle for
/// later unbind/cleanup.
#borrow(name)
#owned(closure)
pub extern "C" fn webview_bind(
  webview : Webview_t,
  name : Bytes,
  call_closure : FuncRef[(CStr, CStr, (Bytes, Bytes) -> Unit) -> Unit],
  closure : (Bytes, Bytes) -> Unit,
) -> BindingHandle = "moonbit_webview_bind"

///|
/// Copies a raw C string into MoonBit-managed bytes, preserving the trailing
/// null terminator.
extern "C" fn webview_copy_cstr(cstr : CStr) -> Bytes = "moonbit_webview_copy_cstr"

///|
/// Checks whether a native binding handle is null.
extern "C" fn webview_binding_is_null(binding : BindingHandle) -> Bool = "moonbit_is_null"

///|
/// Wrapper around `webview_unbind` that also releases the opaque native
/// binding handle returned by `webview_bind`.
#borrow(name)
pub extern "C" fn webview_unbind(
  webview : Webview_t,
  name : Bytes,
  binding : BindingHandle,
) -> Int32 = "moonbit_webview_unbind"

///|
/// extern void webview_return(webview_t w, const char *seq, int status, const char *result);
#borrow(seq, result)
pub extern "C" fn webview_return(
  webview : Webview_t,
  seq : Bytes,
  status : Int32,
  result : Bytes,
) -> Int32 = "webview_return"
