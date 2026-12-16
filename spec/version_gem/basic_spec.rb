# frozen_string_literal: true

# If your version file will be required by a gemspec, do not do this, instead follow README.md#usage

RSpec.describe(VersionGem::Basic) do
  it "raises when no VERSION" do
    expect do
      Module.new do
        extend VersionGem::Basic
      end
    end.to(raise_error(VersionGem::Error, "VERSION must be defined before 'extend VersionGem::Basic'"))
  end

  context "with a simple version module" do
    it "exposes gem_version as a Gem::Version" do
      basic_mod = Module.new do
        VERSION = "1.2.3"
      end
      basic_mod.extend(VersionGem::Basic)
      expect(basic_mod.gem_version).to(eq(Gem::Version.new("1.2.3")))
      expect(basic_mod.gem_version).to(be_a(Gem::Version))
    end
  end
end
