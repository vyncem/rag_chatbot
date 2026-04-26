# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

# Clear existing documents
Document.destroy_all

# Sample documents for the RAG system
Document.create!(
  title: "Introduction to Ruby on Rails",
  content: "Ruby on Rails, or Rails, is a server-side web application framework written in Ruby under the MIT License. Rails is a model–view–controller (MVC) framework, providing default structures for a database, a web service, and web pages."
)

Document.create!(
  title: "What is RAG?",
  content: "Retrieval-Augmented Generation (RAG) is a technique that combines the strengths of retrieval-based and generation-based models for natural language processing. It retrieves relevant documents from a knowledge base and uses them to augment the input of a language model, leading to more accurate and informative responses."
)

Document.create!(
  title: "How to use RubyLLM",
  content: "RubyLLM is a Ruby library that provides a simple interface to various large language models. It supports multiple providers like OpenAI, Anthropic, and local models. To use it, you typically create an LLM instance and call the generate method with a prompt."
)

Document.create!(
  title: "SQLite Database Basics",
  content: "SQLite is a C-language library that implements a small, fast, self-contained, high-reliability, full-featured, SQL database engine. It is the most used database engine in the world. SQLite is built into all mobile phones and most computers and comes bundled inside countless other applications."
)

Document.create!(
  title: "Building a Chatbot with Rails",
  content: "Building a chatbot with Ruby on Rails involves setting up a controller to handle chat messages, a model to store conversation history, and integrating with a language model API. You can use Hotwire for real-time updates or traditional form submissions for simplicity."
)

puts "Seeded #{Document.count} documents"