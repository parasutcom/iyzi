# Iyzi

[![Build Status](https://travis-ci.org/parasutcom/iyzi.svg?branch=master)](https://travis-ci.org/parasutcom/iyzi)
[![Code Climate](https://codeclimate.com/github/parasutcom/iyzi/badges/gpa.svg)](https://codeclimate.com/github/parasutcom/iyzi)
[![Test Coverage](https://codeclimate.com/github/parasutcom/iyzi/badges/coverage.svg)](https://codeclimate.com/github/parasutcom/iyzi/coverage)

Iyzico ruby client

Checkout api documentations
https://www.iyzico.com/entegrasyon/ozel-yazilim-entegrasyonu/

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'iyzi'
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install iyzi

## Setup

Before using the library, you must supply your Iyzico API key and secret. There are two ways to configure. You can either put the code below into initializer:
```ruby
Iyzi.configure do |config|
  config.api_key  = 'API_KEY'
  config.secret   = 'SECRET'
  config.base_url = 'BASE_API_URL' # default 'https://api.iyzipay.com/' if not specified
  config.proxy_url = 'http://proxy-host:port' # optional
end
```
or you could send configuration object as a parameter
```ruby
config = Iyzi::Configuration.new(
  api_key: 'API_KEY',
  secret: 'SECRET',
  proxy_url: 'http://proxy-host:port' # optional
)
params = { bin_number: '411111', config: config }
Iyzi.bin_control(params)
```

## Usage

Checkout [examples](examples.md)

## Supported Endpoints
Checked items are supported

- [x] Yeni Alt Üye İşyeri Ekleme Servisi /onboarding/submerchant POST
- [x] Alt Üye İşyeri Güncelleme Servisi /onboarding/submerchant PUT
- [x] Ödeme (Auth) Servisi /payment/iyzipos/auth/ecom POST
- [x] 3D Secure Ödeme (initialize 3DS) Başlatma Servisi /payment/iyzipos/initialize3ds/ecom POST
- [x] 3D Secure Ödeme (Auth 3DS) Servisi /payment/iyzipos/auth3ds/ecom POST
- [ ] Ön Otorizasyon (PreAuth) Servisi /payment/iyzipos/preauth/ecom POST
- [ ] Son Otorizasyon (PostAuth=Capture) Servisi /payment/iyzipos/postauth POST
- [ ] İptal (Cancel) Servisi /payment/iyzipos/cancel POST
- [ ] İade (Refund) Servisi /payment/iyzipos/refund POST
- [ ] İade (Refund) Servisi - İadeyi Üye İşyerinin Üstlendiği /payment/iyzipos/refund/merchant/charge POST
- [ ] Para Transferi İçin Ürüne Onay Verme Servisi /payment/iyzipos/item/approve POST
- [ ] Para Transferi İçin Ürüne Verilen Onayı Geri Çekme Servisi /payment/iyzipos/item/disapprove POST
- [ ] Mahsuplaşma - Alt Üye İşyerine Para Gönderme Servisi /crossbooking/send POST
- [ ] Mahsuplaşma - Alt Üye İşyerinden Para Alma Servisi /crossbooking/receive POST
- [x] Servis Ayakta mı Testi (Healthcheck) /payment/test GET
- [x] BIN Kontrol Servisi /payment/bin/check POST
- [x] Taksit Matrisi (Installment) Servisi /payment/iyzipos/installment POST
- [x] Ödemeden Bağımsız Kart Ekleme Servisi /cardstorage/card POST
- [x] Ödemeden Bağımsız Kart Silme Servisi /cardstorage/card DELETE
- [x] Ödemeden Bağımsız Kart Bilgilerini Çekme Servisi /cardstorage/cards POST
- [ ] Parası Transferi Yapılan İşlemler Servisi /reporting/settlement/payoutcompleted POST
- [ ] Para Transferi Bankadan Geri Dönenler Servisi /reporting/settlement/bounced POST
- [x] initializeCheckoutForm /payment/iyzipos/checkoutform/initialize/ecom POST
- [x] Callback & getAuthResponse /payment/iyzipos/checkoutform/auth/ecom/detail POST

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, see Release below.

## License

The gem is available as open source under the terms of the [MIT License](http://opensource.org/licenses/MIT).

## Release

Only CI publishes this gem, to GitHub Packages (org `parasutcom`); never `gem push` it by hand. A version that is
already published is skipped, so a new release needs a version bump.

### From the default branch (a real release)

1. In the change's PR, or a separate PR, bump `VERSION` in `lib/iyzi/version.rb`.
2. Merge the PR into `master`. The "Publish Ruby Gem" workflow publishes it.
3. Check the Actions run: it logs `Publishing iyzi X.Y.Z.`; `already published, skipping` means the version was not bumped.

### From a branch (a trial build)

1. On the branch, make the version a prerelease, e.g. `X.Y.Z.pre.1`.
2. Actions → "Publish Ruby Gem" → Run workflow → pick the branch.
3. Pin the exact version in the consumer; Bundler installs a prerelease only when it is named.

Never publish a plain version (`X.Y.Z`) from a branch: it looks like a real release and `master` can never
publish that version again. The workflow does not block it.

### Using it

Consumers pin the version and the source:

```ruby
gem 'iyzi', 'X.Y.Z', source: 'https://rubygems.pkg.github.com/parasutcom'
```

and upgrade with `bundle update iyzi --conservative`, committing `Gemfile.lock` with it.

Bundler needs a token even for reads. Locally, store the team's shared read-only token once with
`parasut packages-token` (devstack); outside devstack, `export BUNDLE_RUBYGEMS__PKG__GITHUB__COM=x-access-token:<token>`.
Never write the token into a file.

Release flows of all Paraşüt packages: https://claude.ai/artifact/2ohikyjijJUbT8FhEFPyS5
