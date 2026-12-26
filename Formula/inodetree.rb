class Inodetree < Formula
  desc "Fast disk space analyzer with an interactive treemap"
  homepage "https://github.com/Juanmidev1/inodetree"
  url "https://github.com/Juanmidev1/inodetree/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "06601f093e0c299938f41d591d691b8e247119fffcc766c6c07c719221ff9044"
  license "MIT"
  head "https://github.com/Juanmidev1/inodetree.git", branch: "main"

  depends_on "librsvg" => :build
  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args

    iconset = buildpath/"inodetree.iconset"
    iconset.mkpath
    (buildpath/"icon.svg").write(<<~SVG)
      <svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024"><defs><linearGradient id="bg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#2B3247"/><stop offset="1" stop-color="#0B0D14"/></linearGradient><linearGradient id="gloss" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".30"/><stop offset=".5" stop-color="#fff" stop-opacity="0"/></linearGradient><linearGradient id="rim" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".35"/><stop offset=".4" stop-color="#fff" stop-opacity=".04"/><stop offset="1" stop-color="#fff" stop-opacity=".10"/></linearGradient><filter id="sh" x="-10%" y="-10%" width="120%" height="125%"><feDropShadow dx="0" dy="14" stdDeviation="16" flood-color="#000" flood-opacity=".5"/></filter><linearGradient id="o" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#FF9A4D"/><stop offset="1" stop-color="#E8591F"/></linearGradient><linearGradient id="p" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#B07CFF"/><stop offset="1" stop-color="#6C3CD8"/></linearGradient><linearGradient id="g" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#46E3A0"/><stop offset="1" stop-color="#17A06C"/></linearGradient><linearGradient id="b" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#58AEFF"/><stop offset="1" stop-color="#2468DB"/></linearGradient><linearGradient id="y" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#FFDD5C"/><stop offset="1" stop-color="#F0A010"/></linearGradient><linearGradient id="t" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#34DBD4"/><stop offset="1" stop-color="#0E8F8C"/></linearGradient><linearGradient id="r" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#FF6676"/><stop offset="1" stop-color="#D32E48"/></linearGradient><linearGradient id="s" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#9DB0C6"/><stop offset="1" stop-color="#586A82"/></linearGradient><linearGradient id="k" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#FF78B8"/><stop offset="1" stop-color="#CC3A86"/></linearGradient><linearGradient id="v" x1="0" y1="0" x2="0.35" y2="1"><stop offset="0" stop-color="#8E9BFF"/><stop offset="1" stop-color="#4A52D4"/></linearGradient></defs><rect x="100" y="100" width="824" height="824" rx="185" fill="url(#bg)" filter="url(#sh)"/><rect x="102" y="102" width="820" height="820" rx="183" fill="none" stroke="url(#rim)" stroke-width="4"/><rect x="164" y="164" width="330" height="380" rx="26" fill="url(#o)"/><rect x="164" y="164" width="330" height="380" rx="26" fill="url(#gloss)"/><rect x="165.5" y="165.5" width="327" height="377" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="510" y="164" width="350" height="220" rx="26" fill="url(#p)"/><rect x="510" y="164" width="350" height="220" rx="26" fill="url(#gloss)"/><rect x="511.5" y="165.5" width="347" height="217" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="510" y="400" width="165" height="144" rx="26" fill="url(#g)"/><rect x="510" y="400" width="165" height="144" rx="26" fill="url(#gloss)"/><rect x="511.5" y="401.5" width="162" height="141" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="691" y="400" width="169" height="144" rx="26" fill="url(#b)"/><rect x="691" y="400" width="169" height="144" rx="26" fill="url(#gloss)"/><rect x="692.5" y="401.5" width="166" height="141" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="164" y="560" width="200" height="300" rx="26" fill="url(#y)"/><rect x="164" y="560" width="200" height="300" rx="26" fill="url(#gloss)"/><rect x="165.5" y="561.5" width="197" height="297" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="380" y="560" width="210" height="180" rx="26" fill="url(#t)"/><rect x="380" y="560" width="210" height="180" rx="26" fill="url(#gloss)"/><rect x="381.5" y="561.5" width="207" height="177" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="380" y="756" width="210" height="104" rx="26" fill="url(#r)"/><rect x="380" y="756" width="210" height="104" rx="26" fill="url(#gloss)"/><rect x="381.5" y="757.5" width="207" height="101" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="606" y="560" width="254" height="110" rx="26" fill="url(#s)"/><rect x="606" y="560" width="254" height="110" rx="26" fill="url(#gloss)"/><rect x="607.5" y="561.5" width="251" height="107" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="606" y="686" width="120" height="174" rx="26" fill="url(#k)"/><rect x="606" y="686" width="120" height="174" rx="26" fill="url(#gloss)"/><rect x="607.5" y="687.5" width="117" height="171" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="742" y="686" width="118" height="174" rx="26" fill="url(#v)"/><rect x="742" y="686" width="118" height="174" rx="26" fill="url(#gloss)"/><rect x="743.5" y="687.5" width="115" height="171" rx="24.5" fill="none" stroke="#fff" stroke-opacity=".28" stroke-width="3"/><rect x="180" y="180" width="168" height="210" rx="14" fill="#fff" fill-opacity=".20"/><rect x="180" y="180" width="168" height="210" rx="14" fill="none" stroke="#fff" stroke-opacity=".38" stroke-width="2.5"/><rect x="364" y="180" width="114" height="100" rx="14" fill="#fff" fill-opacity=".20"/><rect x="364" y="180" width="114" height="100" rx="14" fill="none" stroke="#fff" stroke-opacity=".38" stroke-width="2.5"/><rect x="364" y="296" width="114" height="94" rx="14" fill="#fff" fill-opacity=".20"/><rect x="364" y="296" width="114" height="94" rx="14" fill="none" stroke="#fff" stroke-opacity=".38" stroke-width="2.5"/><rect x="180" y="406" width="180" height="122" rx="14" fill="#fff" fill-opacity=".20"/><rect x="180" y="406" width="180" height="122" rx="14" fill="none" stroke="#fff" stroke-opacity=".38" stroke-width="2.5"/><rect x="376" y="406" width="102" height="122" rx="14" fill="#fff" fill-opacity=".20"/><rect x="376" y="406" width="102" height="122" rx="14" fill="none" stroke="#fff" stroke-opacity=".38" stroke-width="2.5"/></svg>
    SVG
    [16, 32, 128, 256, 512].each do |size|
      system "rsvg-convert", "-w", size.to_s, "-h", size.to_s, "icon.svg",
             "-o", iconset/"icon_#{size}x#{size}.png"
      system "rsvg-convert", "-w", (size * 2).to_s, "-h", (size * 2).to_s, "icon.svg",
             "-o", iconset/"icon_#{size}x#{size}@2x.png"
    end
    system "iconutil", "-c", "icns", iconset, "-o", buildpath/"inodetree.icns"

    plist_version = version.to_s[/\A\d+(\.\d+)*/] || "0"
    app = prefix/"Inodetree.app"
    (app/"Contents/MacOS").mkpath
    (app/"Contents/Resources").mkpath
    cp bin/"inodetree", app/"Contents/MacOS/inodetree"
    cp buildpath/"inodetree.icns", app/"Contents/Resources/inodetree.icns"
    (app/"Contents/Info.plist").write <<~PLIST
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleName</key><string>Inodetree</string>
        <key>CFBundleDisplayName</key><string>Inodetree</string>
        <key>CFBundleIdentifier</key><string>io.github.juanmidev1.inodetree</string>
        <key>CFBundleExecutable</key><string>inodetree</string>
        <key>CFBundleIconFile</key><string>inodetree</string>
        <key>CFBundlePackageType</key><string>APPL</string>
        <key>CFBundleShortVersionString</key><string>#{plist_version}</string>
        <key>LSApplicationCategoryType</key><string>public.app-category.utilities</string>
        <key>LSMinimumSystemVersion</key><string>11.0</string>
        <key>NSHighResolutionCapable</key><true/>
        <key>NSAppleEventsUsageDescription</key><string>inodetree asks Finder to move files to the Trash.</string>
      </dict>
      </plist>
    PLIST
    system "codesign", "--force", "--sign", "-", app
  end

  def caveats
    <<~EOS
      Inodetree.app is built into #{opt_prefix}. If it is not in /Applications yet:
        ln -sf #{opt_prefix}/Inodetree.app /Applications/Inodetree.app
    EOS
  end

  test do
    (testpath/"scan/sub").mkpath
    (testpath/"scan/sub/payload.bin").write("x" * 100_000)

    output = shell_output("#{bin}/inodetree --headless #{testpath}/scan")
    assert_match "Largest folders:", output
    assert_match "payload.bin", output

    assert_path_exists prefix/"Inodetree.app/Contents/Resources/inodetree.icns"
    assert_match "io.github.juanmidev1.inodetree", (prefix/"Inodetree.app/Contents/Info.plist").read
  end
end
