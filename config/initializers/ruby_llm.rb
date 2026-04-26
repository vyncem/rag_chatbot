# Configure RubyLLM
# You need to set up at least one provider API key.
# For example, to use OpenAI:
#
#   RubyLLM.configure do |config|
#     config.openai_access_key = ENV['OPENAI_ACCESS_KEY']
#   end
#
# See https://github.com/anomalyco/ruby_llm for more details.

# For development, you can use a local model with Ollama:
#   RubyLLM.configure do |config|
#     config.ollama_host = 'http://localhost:11434'
#   end
#   
RubyLLM.configure do |config|
  config.openai_api_key = ENV["OPENAI_API_KEY"] || Rails.application.credentials.dig(:openai_api_key)
  # config.default_model = "gpt-4.1-nano"

  config.gemini_api_key = ENV["GEMINI_API_KEY"]
  config.gemini_api_base = "https://generativelanguage.googleapis.com/v1"

  # Use the new association-based acts_as API (recommended)
  config.use_new_acts_as = true
end
