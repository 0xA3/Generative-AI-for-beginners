package client.chat;

typedef ResponseData = {
	choices:Array<{
		finish_reason:String,
		index:Int,
		message: {
			role:String,
			content:String
		}
	}>,
	created:Int,
	model:String,
	system_fingerprint:String,
	object:String,
	usage: {
		completion_tokens:Int,
		prompt_tokens:Int,
		total_tokens:Int
	},
	id:String,
	timings: {
		prompt_n:Int,
		prompt_ms:Float,
		prompt_per_token_ms:Float,
		prompt_per_second:Float,
		predicted_n:Int,
		predicted_ms:Float,
		predicted_per_token_ms:Float,
		predicted_per_second:Float
	}
}
