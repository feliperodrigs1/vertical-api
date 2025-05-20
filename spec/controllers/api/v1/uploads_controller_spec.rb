require 'rails_helper'

RSpec.describe 'API::V1::UploadsController', type: :request do
  describe 'POST #upload_txt' do
    context 'when the file is valid' do
      let(:txt_file) do
        file_content = <<~TXT
          0000000001                                     John Doe00000000001000000002     1111.5020200507
        TXT

        Tempfile.new(['valid', '.txt']).tap { |f| f.write(file_content); f.rewind }
      end

      it 'should return success (200)' do
        post '/api/v1/upload_txt', params: { file: fixture_file_upload(txt_file.path, 'text/plain') }

        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ 'message' => 'Arquivo processado com sucesso' })
      end
    end

    context 'when the file is invalid' do
      let(:txt_file) { Tempfile.new(['image', '.jpg']).tap { |f| f.write("not a text file"); f.rewind } }

      it 'should return an error (500)' do
        post '/api/v1/upload_txt', params: { file: fixture_file_upload(txt_file.path, 'application/pdf') }

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)).to eq({ 'error' => 'Arquivo inválido. Envie um .txt' })
      end
    end

    context 'when no file is uploaded' do
      it 'should return an error (500)' do
        post '/api/v1/upload_txt'

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)).to eq({ 'error' => 'Arquivo inválido. Envie um .txt' })
      end
    end
  end
end
