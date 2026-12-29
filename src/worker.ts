import { assetUrl, packages } from "../packages";

interface RequestMatch {
  KeyWord: string;
  MatchType: string;
}

interface FieldMatch {
  PackageMatchField: string;
  RequestMatch: RequestMatch;
}

interface SearchRequest {
  Query?: RequestMatch;
  Inclusions?: FieldMatch[];
  Filters?: FieldMatch[];
}

const architectures = [
  ["x64", "windows-amd64"],
  ["arm64", "windows-arm64"],
] as const;

const catalog = Object.entries(packages)
  .map(([name, pkg]) => {
    const publisher = pkg.repo.split("/")[0];
    return {
      name,
      publisher,
      id: `${publisher}.${name}`,
      pkg,
      installers: architectures
        .filter(([, target]) => pkg.sha256[target])
        .map(([Architecture, target]) => ({
          Architecture,
          InstallerType: "portable",
          InstallerUrl: assetUrl(name, pkg, target),
          InstallerSha256: pkg.sha256[target],
          Commands: [name],
        })),
    };
  })
  .filter(({ installers }) => installers.length);

function matches(value: string, { KeyWord, MatchType }: RequestMatch) {
  if (MatchType === "Exact") return value === KeyWord;
  value = value.toLowerCase();
  const keyword = KeyWord.toLowerCase();
  if (MatchType === "CaseInsensitive") return value === keyword;
  if (MatchType === "StartsWith") return value.startsWith(keyword);
  return value.includes(keyword);
}

function search({ Query, Inclusions = [], Filters = [] }: SearchRequest) {
  return catalog.filter(({ id, name }) => {
    const fields: Record<string, string> = {
      PackageIdentifier: id,
      PackageName: name,
      Command: name,
    };
    // Clients before 1.30 trust the results, so fields missing here (e.g. ProductCode) must not match.
    const matchesField = ({ PackageMatchField, RequestMatch }: FieldMatch) => {
      const value = fields[PackageMatchField];
      return value !== undefined && matches(value, RequestMatch);
    };

    const included =
      (!Query && !Inclusions.length) ||
      (Query && Object.values(fields).some((value) => matches(value, Query))) ||
      Inclusions.some(matchesField);
    return included && Filters.every(matchesField);
  });
}

export default {
  async fetch(request: Request) {
    const { pathname } = new URL(request.url);

    if (pathname === "/information") {
      return Response.json({
        Data: {
          SourceIdentifier: "PeronGH",
          ServerSupportedVersions: ["1.4.0"],
        },
      });
    }

    if (pathname === "/manifestSearch") {
      return Response.json({
        Data: search((await request.json()) as SearchRequest).map(
          ({ id, name, publisher, pkg }) => ({
            PackageIdentifier: id,
            PackageName: name,
            Publisher: publisher,
            Versions: [{ PackageVersion: pkg.version }],
          }),
        ),
      });
    }

    if (pathname.startsWith("/packageManifests/")) {
      const requested = pathname
        .slice("/packageManifests/".length)
        .toLowerCase();
      const found = catalog.find(({ id }) => id.toLowerCase() === requested);
      // Clients treat a plain 404 as a broken source, not a missing package.
      if (!found) return new Response(null, { status: 204 });
      const { id, name, publisher, pkg, installers } = found;
      return Response.json({
        Data: {
          PackageIdentifier: id,
          Versions: [
            {
              PackageVersion: pkg.version,
              DefaultLocale: {
                PackageLocale: "en-US",
                Publisher: publisher,
                PackageName: name,
                PackageUrl: `https://github.com/${pkg.repo}`,
                License: pkg.license,
                ShortDescription: pkg.description,
              },
              Installers: installers,
            },
          ],
        },
      });
    }

    return new Response(null, { status: 404 });
  },
};
