# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_patentportfolio"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Company Patent Portfolio API - Ruby Client"
  spec.description   = "Company Patent Portfolio returns a company's US patents in one call: total patents, how many in the last 5 years, first and latest grant dates, its top technology areas (CPC classes) and newest patents. Paid plans add patents per year for 20 years, its top inventors and its most-cited patents. Company names are matched with legal suffixes ignored. Updated weekly from USPTO."
  spec.homepage      = "https://apiverve.com/marketplace/patentportfolio?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/patentportfolio-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/patentportfolio"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
