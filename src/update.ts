import { $ } from "bun";
import {
  assetName,
  assetUrl,
  packages,
  targets,
  type Package,
  type Target,
} from "../packages";

interface Release {
  tag_name: string;
  assets: { name: string; digest: string }[];
}

async function fetchLatest(
  name: string,
  { repo, description, license }: Package,
): Promise<Package> {
  const release: Release = await $`gh api repos/${repo}/releases/latest`.json();
  const digests = new Map(
    release.assets.map((asset) => [asset.name, asset.digest]),
  );
  const sha256 = Object.fromEntries(
    targets.map((target) => [
      target,
      digests.get(assetName(name, target))?.replace("sha256:", ""),
    ]),
  );
  return {
    repo,
    description,
    license,
    version: release.tag_name.replace("v", ""),
    sha256,
  };
}

function renderFormula(name: string, pkg: Package) {
  const className = name.replace(/(?:^|-)(\w)/g, (_, letter: string) =>
    letter.toUpperCase(),
  );
  const renderArch = (block: string, target: Target) =>
    pkg.sha256[target]
      ? `    ${block} do
      url "${assetUrl(name, pkg, target)}"
      sha256 "${pkg.sha256[target]}"
    end
`
      : "";

  return `class ${className} < Formula
  desc ${JSON.stringify(pkg.description)}
  homepage "https://github.com/${pkg.repo}"
  version "${pkg.version}"
  license "${pkg.license}"

  on_macos do
${renderArch("on_arm", "darwin-arm64")}${renderArch("on_intel", "darwin-amd64")}  end

  on_linux do
${renderArch("on_arm", "linux-arm64")}${renderArch("on_intel", "linux-amd64")}  end

  def install
    bin.install Dir["${name}-*"].first => "${name}"
  end

  test do
    system bin/"${name}", "--help"
  end
end
`;
}

const names = Bun.argv.length > 2 ? Bun.argv.slice(2) : Object.keys(packages);
for (const name of names) {
  const current = packages[name];
  if (!current) throw new Error(`Unknown package: ${name}`);
  const pkg = await fetchLatest(name, current);

  const json = `packages/${name}.json`;
  const formula = `Formula/${name}.rb`;
  await Bun.write(json, `${JSON.stringify(pkg, null, 2)}\n`);
  await Bun.write(formula, renderFormula(name, pkg));

  // The index is included so that a new package is committed with its registration.
  const files = ["packages/index.ts", json, formula];
  await $`git add ${files}`;
  const { exitCode } = await $`git diff --cached --quiet -- ${files}`.nothrow();
  if (exitCode)
    await $`git commit -m ${`feat(${name}): update to ${pkg.version}`} -- ${files}`;
}
