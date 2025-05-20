module Api
  module V1
    class UploadsController < ApplicationController
      def upload_txt
        file = params[:file]

        if file&.content_type != 'text/plain'
          render json: { error: 'Arquivo inválido. Envie um .txt' }, status: :unprocessable_entity and return
        end

        content_file  = File.read(file.tempfile)
        valid, errors = OrdersProcessor.call(content_file)

        if valid
          render json: { message: 'Arquivo processado com sucesso' }, status: :ok
        else
          render json: { error: errors }, status: :unprocessable_entity
        end
      end
    end
  end
end
