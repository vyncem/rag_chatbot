class ChatController < ApplicationController
  def index
    @response = nil
    @query = params[:query]
    
    if @query.present?
      rag_service = RagService.new
      @response = rag_service.generate_response(@query)
    end
  end

  def new_document
    # Render form for adding new document
  end

  def create_document
    title = params[:title]
    content = params[:content]
    
    if title.present? && content.present?
      rag_service = RagService.new
      rag_service.add_document(title, content)
      redirect_to chat_index_path, notice: "Document '#{title}' added successfully!"
    else
      redirect_to new_document_chat_index_path, alert: "Title and content are required!"
    end
  end
end
