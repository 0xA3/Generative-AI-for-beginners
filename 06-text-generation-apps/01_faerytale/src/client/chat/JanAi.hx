package client.chat;

import haxe.Json;

class JanAi {
	
	static inline var URL = "http://127.0.0.1:1337/v1/chat/completions";
	
	final apiKey:String;

	public function new( apiKey:String ) {
		this.apiKey = apiKey;
	}

	public function create( model:String, messages:Array<MessageData> ) {
		final requestData = {
			"model": model,
    		"messages": messages
		}
		
		return new HttpLoader().getContent( URL, apiKey, requestData )
		.map( o -> {
			switch o {
				case Failure( failure ): throw( 'Error: $failure' );
				case Success( data ):
					final response:ResponseData = try Json.parse( data )
					catch( e ) throw 'Invalid json: $data';

					if( response.choices.length == 0 ) throw 'Error: no choices in response';
					
					// return Future.irreversible( callback -> callback( response.choices[0].message.content ));
					return response.choices[0].message.content;
			}
		});

	}
}