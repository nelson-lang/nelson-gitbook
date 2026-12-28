# webREST

Low-level HTTP request used by webread, webwrite and websave.

## 📝 Syntax

- fullname = webREST(url, data, filename, params, options)
- [fullname, contentType] = webREST(url, data, filename, params, options)

## 📥 Input argument

- url - a string: address of the web service.
- data - a string: body of the request, or [] (empty) for a request without body.
- filename - a string: file where the response body is written.
- params - a scalar struct: name-value parameters of the request. Field values must be char, string, numeric or logical, and not sparse.
- options - a weboptions object: request method, timeout, credentials, headers and certificate settings.

## 📤 Output argument

- fullname - a character vector: absolute path of the file that holds the response.
- contentType - a character vector: Content-Type header of the response, or an empty char when the server sends none.

## 📄 Description


<b>webREST</b> sends one HTTP request and saves the response body in <b>filename</b>. It is the internal building block of <b>webread</b>, <b>webwrite</b> and <b>websave</b>, which check the arguments, choose the file and decode the response. Scripts should use these functions instead. 

When <b>data</b> is empty, the fields of <b>params</b> are added to <b>url</b> as an encoded query string. When <b>data</b> is not empty, it is sent as the body of the request and <b>url</b> is used as is; the special value '\_\_WEBWRITE\_\_' sends the fields of <b>params</b> as a form-encoded body instead. 

The <b>RequestMethod</b> of <b>options</b> selects the HTTP method: 'get', 'post', 'put', 'delete' or 'patch'. With 'auto', a request with a body uses POST and a request without body uses GET. The <b>Timeout</b> of <b>options</b> limits the time to connect and the time the transfer may stall, not the length of the whole download. When the <b>MediaType</b> of <b>options</b> is 'auto', the request is sent with the Content-Type 'application/x-www-form-urlencoded'. 

An HTTP error status deletes <b>filename</b> and raises the error <b>Nelson:webREST:httpError</b>. A network failure raises <b>Nelson:webREST:curlError</b>.

## 💡 Example

Request that needs a network connection.

```matlab
filename = [tempdir(), 'webREST_example.json'];
params = struct('name', 'Nelson');
[fullname, contentType] = webREST('https://httpbin.org/get', [], filename, params, weboptions())
fileread(fullname)
delete(fullname);
```


## 🔗 See also

[webread](../webtools/webread.md), [webwrite](../webtools/webwrite.md), [websave](../webtools/websave.md), [weboptions](../webtools/weboptions.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
