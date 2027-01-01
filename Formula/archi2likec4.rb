class Archi2likec4 < Formula
  include Language::Python::Virtualenv

  desc "Convert coArchi XML (ArchiMate) to LikeC4 .c4 files"
  homepage "https://github.com/Lenivvenil/archi2likec4"
  url "https://github.com/Lenivvenil/archi2likec4/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "436a81cf2399142ac4eaccd8a313e1cc8b8e82891327dbc6462883f4e50dec22"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archi2likec4 --version")

    # Two systems and a relation, as the coArchi plugin of Archi saves them.
    xmlns = 'xmlns:archimate="http://www.archimatetool.com/archimate"'
    { "Shop" => "id-1", "Payments" => "id-2" }.each do |name, id|
      (testpath/"model/application/ApplicationComponent_#{id}.xml").write <<~XML
        <archimate:ApplicationComponent #{xmlns} name="#{name}" id="#{id}"/>
      XML
    end
    (testpath/"model/relations/FlowRelationship_id-3.xml").write <<~XML
      <archimate:FlowRelationship #{xmlns} name="charges" id="id-3">
        <source xsi:type="archimate:ApplicationComponent" href="ApplicationComponent_id-1.xml#id-1"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"/>
        <target xsi:type="archimate:ApplicationComponent" href="ApplicationComponent_id-2.xml#id-2"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"/>
      </archimate:FlowRelationship>
    XML
    system bin/"archi2likec4", "model", "output"
    generated = testpath.glob("output/**/*.c4").map(&:read).join
    assert_match(/shop -> \S*payments 'charges'/, generated)
  end
end
