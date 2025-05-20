require 'rails_helper'

describe OrdersProcessor do
  subject { described_class.call(file) }

  describe '#call' do

    context 'with valid data' do
      let(:file) do
        file_content = <<~TXT
          0000000001                                     John Doe00000000001000000002     1111.5020200507
        TXT

        Tempfile.new(['valid', '.txt']).tap { |f| f.write(file_content); f.rewind }
      end

      it 'should register the order' do
        expect {
          subject
        }.to change(User, :count)
        .and change(Order, :count)
        .and change(Product, :count)
        .and change(OrderProduct, :count)
      end

      it 'should return valid = true' do
        valid, errors = subject

        expect(valid).to be_truthy
      end
    end

    context 'with invalid data' do
      let(:file) do
        file_content = <<~TXT
          0000000001                                     John Doe00000000001000000002     1111.5099999999
        TXT

        Tempfile.new(['invalid', '.txt']).tap { |f| f.write(file_content); f.rewind }
      end

      it 'should return an error' do
        valid, errors = subject
        
        expect(valid).to be_falsey
        expect(errors).to eq(["Erro na linha 0: invalid date"])
      end

      it 'should not create any records' do
        expect { subject }.to_not change(User, :count)
      end
    end
  end
end
