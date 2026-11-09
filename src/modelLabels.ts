import type { RouteRequestLog } from "./types";

type NamedProvider = { id: string; name: string };

function fusionModelParts(model: string) {
  return (
    /^xxswitch-([0-9a-f]+)\/(.+)$/.exec(model) ??
    /^xxswitch-claude-([0-9a-f]+)--(.+)$/.exec(model)
  );
}

export function requestModelLabel(model: string): string {
  return fusionModelParts(model)?.[2] ?? model;
}

function providerForModel(model: string, providers: NamedProvider[]) {
  const key = fusionModelParts(model)?.[1];
  if (!key) return undefined;
  return providers.find(
    (provider) =>
      Array.from(new TextEncoder().encode(provider.id), (byte) =>
        byte.toString(16).padStart(2, "0"),
      ).join("") === key,
  );
}

export function fusionModelLabel(
  model: string,
  providers: NamedProvider[],
): string {
  const parts = fusionModelParts(model);
  if (!parts) return model;
  return `${parts[2]}（${providerForModel(model, providers)?.name ?? "供应商已移除"}）`;
}

/** Presentation only: never use this label as a grouping key or filter value. */
export function chartModelLabel(
  model: string,
  providers: NamedProvider[],
): string {
  const short = requestModelLabel(model);
  const provider = providerForModel(model, providers);
  return provider ? `${short}（${provider.name}）` : short;
}

/** Format only the recorded mapping suffix; retain failure/cancellation messages verbatim. */
export function routeResultLabel(
  log: Pick<
    RouteRequestLog,
    "model" | "upstream_model" | "provider_name" | "route_result"
  >,
): string {
  const { model, upstream_model, provider_name, route_result } = log;
  if (!upstream_model) return route_result;
  const suffix = ` · ${model} → ${upstream_model}`;
  if (!route_result.endsWith(suffix)) return route_result;

  const from = requestModelLabel(model);
  const to = requestModelLabel(upstream_model);
  const mapping = from === to ? from : `${from} → ${to}`;
  // Use the log's historical provider name, even if that provider was renamed or removed.
  const provider =
    fusionModelParts(model) && provider_name ? `（${provider_name}）` : "";
  return `${route_result.slice(0, -suffix.length)} · ${mapping}${provider}`;
}
