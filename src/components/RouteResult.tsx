import { routeResultLabel } from "../modelLabels";
import type { RouteRequestLog } from "../types";
import { Tooltip } from "./ui";

/** The list and details share a readable label while preserving the full diagnostic text. */
export function RouteResult({
  log,
  className = "",
}: {
  log: RouteRequestLog;
  className?: string;
}) {
  return (
    <Tooltip
      content={<span className="route-result-tooltip">{log.route_result}</span>}
    >
      <span className={`route-result-label ${className}`} tabIndex={0}>
        {routeResultLabel(log)}
      </span>
    </Tooltip>
  );
}
