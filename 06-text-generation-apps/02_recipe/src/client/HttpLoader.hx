package client;

import haxe.Json;

using tink.CoreApi;

class HttpLoader {
	
	public function new() {}

	public function getContent( url:String, apiKey:String, ?postData:Any, ?contentType = "application/json" ) {
		final isPost = postData != null;
		return Future.irreversible( callback -> {
			var h = new haxe.Http( url );
			if( isPost ) {
				h.setPostData( Json.stringify( postData ));
				h.addHeader( "Content-type", contentType );
				h.addHeader( "Authorization", 'Bearer $apiKey' );
			}
			h.onData = data -> callback( Success( data ));
			h.onError = error -> callback( Failure( error ));
			h.request( isPost );
		});
	}
}