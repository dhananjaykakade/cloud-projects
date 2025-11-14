require 'sinatra'
require 'sinatra/json'
require 'mongo'
require 'dotenv/load'
require 'json'

# MongoDB connection
MONGO_URL = ENV['MONGO_URL'] || 'mongodb://localhost:27017'
MONGO_DB = ENV['MONGO_DB'] || 'products_db'

client = Mongo::Client.new(MONGO_URL, database: MONGO_DB)
products = client[:products]

# CORS
before do
  headers 'Access-Control-Allow-Origin' => '*',
          'Access-Control-Allow-Methods' => ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
          'Access-Control-Allow-Headers' => 'Content-Type'
  
  halt 200 if request.request_method == 'OPTIONS'
end

# Parse JSON body
before do
  if request.content_type&.include?('application/json')
    body = request.body.read
    @json_body = JSON.parse(body) unless body.empty?
  end
end

# Root endpoint
get '/' do
  json message: 'Welcome to Sinatra Product API',
       docs: '/api/products',
       health: '/health'
end

# Health check
get '/health' do
  begin
    client.database.command(ping: 1)
    json status: 'healthy', database: 'connected'
  rescue => e
    status 500
    json status: 'unhealthy', error: e.message
  end
end

# Get all products
get '/api/products' do
  results = products.find.map do |doc|
    doc['_id'] = doc['_id'].to_s
    doc
  end
  json results
end

# Get single product
get '/api/products/:id' do
  begin
    doc = products.find(_id: BSON::ObjectId(params[:id])).first
    if doc
      doc['_id'] = doc['_id'].to_s
      json doc
    else
      status 404
      json error: 'Product not found'
    end
  rescue BSON::ObjectId::Invalid
    status 400
    json error: 'Invalid product ID'
  end
end

# Create product
post '/api/products' do
  begin
    data = @json_body
    
    # Validation
    required_fields = ['name', 'price', 'quantity', 'category']
    missing_fields = required_fields.select { |field| data[field].nil? }
    
    unless missing_fields.empty?
      status 400
      return json error: "Missing required fields: #{missing_fields.join(', ')}"
    end
    
    # Add timestamps
    now = Time.now.utc
    data['created_at'] = now
    data['updated_at'] = now
    
    # Insert
    result = products.insert_one(data)
    
    # Return created document
    doc = products.find(_id: result.inserted_id).first
    doc['_id'] = doc['_id'].to_s
    
    status 201
    json doc
  rescue => e
    status 500
    json error: e.message
  end
end

# Update product
put '/api/products/:id' do
  begin
    data = @json_body
    data['updated_at'] = Time.now.utc
    
    result = products.update_one(
      { _id: BSON::ObjectId(params[:id]) },
      { '$set' => data }
    )
    
    if result.matched_count.zero?
      status 404
      json error: 'Product not found'
    else
      doc = products.find(_id: BSON::ObjectId(params[:id])).first
      doc['_id'] = doc['_id'].to_s
      json doc
    end
  rescue BSON::ObjectId::Invalid
    status 400
    json error: 'Invalid product ID'
  rescue => e
    status 500
    json error: e.message
  end
end

# Delete product
delete '/api/products/:id' do
  begin
    result = products.delete_one(_id: BSON::ObjectId(params[:id]))
    
    if result.deleted_count.zero?
      status 404
      json error: 'Product not found'
    else
      status 204
    end
  rescue BSON::ObjectId::Invalid
    status 400
    json error: 'Invalid product ID'
  end
end

# Error handlers
error 404 do
  json error: 'Not found'
end

error 500 do
  json error: 'Internal server error'
end
