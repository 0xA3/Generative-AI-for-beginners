import client.chat.JanAi;
import Sys.println;

// download and install jan.ai client
// install the gemma-3n-E4B-it-IQ4_XS model
// in Settings / Model Providers / Llama.cpp start the model
// in Settings add API key "secret-key-123"
// in Settings start API server


// generating recipes got blocked errors. So I changed it to generate jokes
class Main {
	
	static function main() {
		new dotenv.Dotenv().load();
		
		final client = new JanAi( Sys.getEnv("JAN_API_KEY") );
		
		final model = "gemma-3n-E4B-it-IQ4_XS";
		
		println( "No of jokes (for example, 5):" );
		final no_jokes = Sys.stdin().readLine();

		println( "List of topics (for example, birds, bees, cats):" );
		final topics = Sys.stdin().readLine();

		println( "Filter (for example, rude jokes, offensive jokes):" );
		final filter = Sys.stdin().readLine();

		final prompt = 'Tell me $no_jokes jokes about $topics, no $filter';
		final messages = [{ "role": "user", "content": prompt }];
		
		println( "Generating " + ( no_jokes == "1" ? "a joke..." : '$no_jokes jokes...' ));

		client.create( model, messages )
		.handle( response -> {
			println( "Recipes:" );
			println( response );

			final old_prompt_result = response;
			final prompt_shopping = "Produce a shopping list, for a fun snack or drink to be enjoyed while telling jokes.";
			final new_prompt = 'Given topics $topics and these generated jokes: $old_prompt_result, $prompt_shopping';
			final new_messages = [{ "role": "user", "content": new_prompt }];
			
			client.create( model, new_messages, 1, 160 )
			.handle( response -> {
				println( "\n=====Shopping list ======= \n" );
				println( response );
			});
		});
	}
}
