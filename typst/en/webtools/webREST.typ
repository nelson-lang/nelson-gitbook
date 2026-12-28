#import "nelson_help.typ": *

= webREST <webtools:webREST>

Low-level HTTP request used by webread, webwrite and websave.

== Syntax

- #raw("fullname = webREST(url, data, filename, params, options)");
- #raw("[fullname, contentType] = webREST(url, data, filename, params, options)");

== Input argument

/ url: a string: address of the web service.
/ data: a string: body of the request, or \[\] (empty) for a request without body.
/ filename: a string: file where the response body is written.
/ params: a scalar struct: name-value parameters of the request. Field values must be char, string, numeric or logical, and not sparse.
/ options: a weboptions object: request method, timeout, credentials, headers and certificate settings.

== Output argument

/ fullname: a character vector: absolute path of the file that holds the response.
/ contentType: a character vector: Content-Type header of the response, or an empty char when the server sends none.

== Description

#strong[webREST]; sends one HTTP request and saves the response body in #strong[filename];. It is the internal building block of #strong[webread];, #strong[webwrite]; and #strong[websave];, which check the arguments, choose the file and decode the response. Scripts should use these functions instead.

 When #strong[data]; is empty, the fields of #strong[params]; are added to #strong[url]; as an encoded query string. When #strong[data]; is not empty, it is sent as the body of the request and #strong[url]; is used as is; the special value '\_\_WEBWRITE\_\_' sends the fields of #strong[params]; as a form-encoded body instead.

 The #strong[RequestMethod]; of #strong[options]; selects the HTTP method: 'get', 'post', 'put', 'delete' or 'patch'. With 'auto', a request with a body uses POST and a request without body uses GET. The #strong[Timeout]; of #strong[options]; limits the time to connect and the time the transfer may stall, not the length of the whole download. When the #strong[MediaType]; of #strong[options]; is 'auto', the request is sent with the Content-Type 'application\/x-www-form-urlencoded'.

 An HTTP error status deletes #strong[filename]; and raises the error #strong[Nelson:webREST:httpError];. A network failure raises #strong[Nelson:webREST:curlError];.


== Example

Request that needs a network connection.

``````matlab
filename = [tempdir(), 'webREST_example.json'];
params = struct('name', 'Nelson');
[fullname, contentType] = webREST('https://httpbin.org/get', [], filename, params, weboptions())
fileread(fullname)
delete(fullname);
``````


== See also

#nlink(<webtools:webread>)[webread];, #nlink(<webtools:webwrite>)[webwrite];, #nlink(<webtools:websave>)[websave];, #nlink(<webtools:weboptions>)[weboptions];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
