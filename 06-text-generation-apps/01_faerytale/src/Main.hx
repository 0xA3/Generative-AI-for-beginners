import client.chat.JanAi;

// download and install jan.ai client
// install the gemma-3n-E4B-it-IQ4_XS model
// in Settings / Model Providers / Llama.cpp start the model
// in Settings add API key "secret-key-123"
// in Settings start API server

class Main {
	
	static function main() {
		new dotenv.Dotenv().load();
		
		final client = new JanAi( Sys.getEnv("JAN_API_KEY") );
		
		final model = "gemma-3n-E4B-it-IQ4_XS";
		
		final prompt = "Complete the following: Once upon a time there was a";
		final messages = [{ "role": "user", "content": prompt }];
		
		client.create( model, messages )
		.handle( response -> Sys.println( response ));
	}
}
