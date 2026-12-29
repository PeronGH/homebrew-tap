import pintle from "./pintle.json";

export const targets = [
  "darwin-arm64",
  "darwin-amd64",
  "linux-arm64",
  "linux-amd64",
  "windows-arm64",
  "windows-amd64",
] as const;

export type Target = (typeof targets)[number];

export interface Package {
  repo: string;
  description: string;
  license: string;
  version: string;
  sha256: Partial<Record<Target, string>>;
}

export const packages: Record<string, Package> = { pintle };

export function assetName(name: string, target: Target) {
  return `${name}-${target}${target.startsWith("windows-") ? ".exe" : ""}`;
}

export function assetUrl(
  name: string,
  { repo, version }: Package,
  target: Target,
) {
  return `https://github.com/${repo}/releases/download/v${version}/${assetName(name, target)}`;
}
