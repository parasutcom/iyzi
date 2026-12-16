require 'spec_helper'

# Regression test for the payment request Iyzico receives. Iyzico checks the Authorization
# signature against the body it receives, so the body must be byte for byte the JSON the
# signature was computed from. The expected body and signature were recorded from 0.8.5,
# before the HTTP client dependencies changed, and must stay the same whichever Faraday
# version sends the request.
describe 'Iyzico payment request' do
  let(:url) { 'https://sandbox-api.iyzipay.com/payment/auth' }
  let(:config) do
    Iyzi::Configuration.new(api_key: 'key', secret: 'secret', base_url: 'https://sandbox-api.iyzipay.com')
  end
  let(:request_class) do
    Class.new(Iyzi::Request) do
      def to_pki
        'pki'
      end
    end
  end
  let(:options) do
    {
      locale: 'tr', conversation_id: '123', price: '1.0', paid_price: 1.1, installment: 1,
      basket_items: [
        { id: 'B1', name: 'Çay & Şeker "özel"', price: '0.6' },
        { id: 'B2', name: 'Ürün <b>/2</b>', price: '0.4' }
      ],
      buyer: { name: 'Ağrı', surname: 'Öztürk', city: 'İstanbul', empty: '' },
      config: config
    }
  end
  let(:request) { request_class.new(:post, '/payment/auth', options) }

  let(:expected_body) do
    '{"locale":"tr","conversationId":"123","price":"1.0","paidPrice":1.1,"installment":1,' \
      '"basketItems":[{"id":"B1","name":"Çay & Şeker \"özel\"","price":"0.6"},' \
      '{"id":"B2","name":"Ürün <b>/2</b>","price":"0.4"}],' \
      '"buyer":{"name":"Ağrı","surname":"Öztürk","city":"İstanbul"}}'
  end
  let(:expected_authorization) do
    'IYZWSv2 YXBpS2V5OmtleSZyYW5kb21LZXk6cm5kMTIzJnNpZ25hdHVyZTo2YTRiOTYwZDEwMGM2MjhmMDEzMDdiODMxYzdiZTQ4ZTU3' \
      'ZmFlN2E3MzY2ODJkNTA0NWY3YjU1NWIzN2MxN2Qx'
  end
  let(:response_body) { '{"status":"success","paymentId":"1","itemTransactions":[{"paidPrice":"1.1"}]}' }

  before do
    allow(SecureRandom).to receive(:urlsafe_base64).and_return('rnd123')
    stub_request(:post, url)
      .to_return(status: 200, body: response_body, headers: { 'Content-Type' => 'application/json;charset=UTF-8' })
  end

  def sent_body
    body = nil
    expect(WebMock).to(have_requested(:post, url).with { |sent| body = sent.body.dup.force_encoding('UTF-8') })
    body
  end

  it 'sends the same body bytes as before' do
    request.response

    expect(sent_body).to eq(expected_body)
  end

  it 'sends exactly the body it signs' do
    request.response

    expect(request.data_to_encrypt).to eq("rnd123/payment/auth#{expected_body}")
    expect("rnd123/payment/auth#{sent_body}").to eq(request.data_to_encrypt)
  end

  it 'sends the same signature and headers as before' do
    request.response

    expect(WebMock).to have_requested(:post, url)
      .with(headers: {
              'Authorization' => expected_authorization,
              'X-Iyzi-Rnd' => 'rnd123',
              'Content-Type' => 'application/json',
              'Accept' => 'application/json'
            })
  end

  it 'parses the JSON answer into the same hash as before' do
    expect(request.response).to eq(
      'status' => 'success', 'payment_id' => '1', 'item_transactions' => [{ 'paid_price' => '1.1' }]
    )
  end
end
