class RagService
  def initialize
    @chat = RubyLLM.chat
  end

  def add_document(title, content)
    # Generate embedding for the content
    embedding_result = RubyLLM.embed(content)
    embedding = embedding_result.vectors.first if embedding_result.respond_to?(:vectors) && embedding_result.vectors.any?
    # Handle case where embedding might be returned differently
    embedding ||= Array.new(384, 0.0) # Fallback to zero vector of reasonable size
    # Store embedding as JSON string
    Document.create!(
      title: title,
      content: content,
      embedding: embedding.to_json
    )
  end

  def search_documents(query, limit = 3)
    # Generate embedding for the query
    embedding_result = RubyLLM.embed(query)
    query_embedding = embedding_result.vectors.first if embedding_result.respond_to?(:vectors) && embedding_result.vectors.any?
    # Handle case where embedding might be returned differently
    query_embedding ||= Array.new(384, 0.0) # Fallback to zero vector
    
    # Retrieve all documents with embeddings
    documents = Document.where.not(embedding: nil)
    
    # Calculate cosine similarity and sort
    scored_documents = documents.map do |doc|
      begin
        doc_embedding = JSON.parse(doc.embedding)
        similarity = cosine_similarity(query_embedding, doc_embedding)
        [doc, similarity]
      rescue
        [doc, 0.0] # Low similarity for documents with embedding issues
      end
    end.sort_by { |_, similarity| -similarity }.first(limit)
    
    # Return just the documents
    scored_documents.map { |doc, _| doc }
  end

  def generate_response(query)
    # Retrieve relevant documents
    relevant_docs = search_documents(query)
    
    # Build context from retrieved documents
    context = relevant_docs.map { |doc| doc.content }.join("\n\n")
    
    # Generate response using LLM with context
    prompt = <<~PROMPT
      You are a helpful assistant. Use the following context to answer the user's question.
      If you don't know the answer based on the context, say so.

      Context:
      #{context}

      Question: #{query}
      Answer:
    PROMPT

    response = @chat.ask(prompt)
    response.content
  end

  private

  def cosine_similarity(vec1, vec2)
    dot_product = vec1.zip(vec2).map { |a, b| a * b }.sum
    magnitude1 = Math.sqrt(vec1.map { |v| v**2 }.sum)
    magnitude2 = Math.sqrt(vec2.map { |v| v**2 }.sum)
    return 0.0 if magnitude1.zero? || magnitude2.zero?
    dot_product / (magnitude1 * magnitude2)
  end
end